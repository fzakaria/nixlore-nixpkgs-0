From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] muon: add `versionCheckHook` to actually run the binaries
Date: Sat, 27 Sep 2025 13:06:25 +0000
Message-ID: <446638.patch.3054905af5e4@nixpkgs.nixlore.dev>
In-Reply-To: <446638@nixpkgs.nixlore.dev>
References: <446638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446638/commits/3054905af5e47f61e1febce62e6910d0080c23dd
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muon/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
index ec6fcf72db78..6bcc58704f63 100644
--- a/pkgs/by-name/mu/muon/package.nix
+++ b/pkgs/by-name/mu/muon/package.nix
@@ -24,6 +24,7 @@
   pkg-config,
   python3,
   writableTmpDirAsHomeHook,
+  versionCheckHook,
   # tests.mpd
   meson,
   mpd,
@@ -42,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkgconf
+    versionCheckHook
   ]
   ++ lib.optionals (!embedSamurai) [ samurai ]
   ++ lib.optionals buildDocs [
@@ -159,6 +161,9 @@ stdenv.mkDerivation (finalAttrs: {
     nasm
   ];
 
+  versionCheckProgramArg = [ "version" ];
+  doInstallCheck = true;
+
   checkPhase = ''
     runHook preCheck
 
@@ -221,7 +226,9 @@ stdenv.mkDerivation (finalAttrs: {
       mesonToMuon = inputs: (lib.subtractLists [ meson ninja ] inputs) ++ [ muonStandalone ];
     in
     mpd.overrideAttrs (prevAttrs: {
-      nativeBuildInputs = mesonToMuon prevAttrs.nativeBuildInputs;
+      nativeBuildInputs = mesonToMuon (prevAttrs.nativeBuildInputs ++ [ versionCheckHook ]);
+
+      doInstallCheck = true;
 
       # muon needs the meson attrs
       muonAutoFeatures = prevAttrs.mesonAutoFeatures;
