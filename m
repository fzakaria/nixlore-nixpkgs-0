From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] muon: add `muon.tests.mpd` to check the setup hook
Date: Sat, 27 Sep 2025 13:06:24 +0000
Message-ID: <446638.patch.a90866b0ba3d@nixpkgs.nixlore.dev>
In-Reply-To: <446638@nixpkgs.nixlore.dev>
References: <446638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446638/commits/a90866b0ba3de9ec765e46eab7720bfdbb99365f
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muon/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
index 82843883db7a..ec6fcf72db78 100644
--- a/pkgs/by-name/mu/muon/package.nix
+++ b/pkgs/by-name/mu/muon/package.nix
@@ -24,6 +24,11 @@
   pkg-config,
   python3,
   writableTmpDirAsHomeHook,
+  # tests.mpd
+  meson,
+  mpd,
+  muonStandalone,
+  ninja,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "muon" + lib.optionalString embedSamurai "-embedded-samurai";
@@ -209,6 +214,20 @@ stdenv.mkDerivation (finalAttrs: {
     runTests = true;
   };
 
+  # try to build a meson + ninja derivation with muon + embedded samu instead
+  passthru.tests.mpd =
+    let
+      # replace meson+ninja with muonStandalone
+      mesonToMuon = inputs: (lib.subtractLists [ meson ninja ] inputs) ++ [ muonStandalone ];
+    in
+    mpd.overrideAttrs (prevAttrs: {
+      nativeBuildInputs = mesonToMuon prevAttrs.nativeBuildInputs;
+
+      # muon needs the meson attrs
+      muonAutoFeatures = prevAttrs.mesonAutoFeatures;
+      muonFlags = prevAttrs.mesonFlags;
+    });
+
   passthru.updateScript = callPackage ./update.nix { };
 
   meta = {
