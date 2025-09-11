From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rofi-pass: add missing phase hooks
Date: Thu, 11 Sep 2025 06:23:00 +0000
Message-ID: <441977.patch.73b6bea9e1f7@nixpkgs.nixlore.dev>
In-Reply-To: <441977@nixpkgs.nixlore.dev>
References: <441977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441977/commits/73b6bea9e1f725582db2b36cf744a26c99b9f0e5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pass/rofi-pass.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/security/pass/rofi-pass.nix b/pkgs/tools/security/pass/rofi-pass.nix
index b49e3f5d1856..7b323436e0a3 100644
--- a/pkgs/tools/security/pass/rofi-pass.nix
+++ b/pkgs/tools/security/pass/rofi-pass.nix
@@ -46,11 +46,15 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp -a rofi-pass $out/bin/rofi-pass
 
     mkdir -p $out/share/doc/rofi-pass/
     cp -a config.example $out/share/doc/rofi-pass/config.example
+
+    runHook postInstall
   '';
 
   wrapperPath = lib.makeBinPath (
@@ -78,6 +82,8 @@ stdenv.mkDerivation {
   );
 
   fixupPhase = ''
+    runHook preFixup
+
     patchShebangs $out/bin
 
     wrapProgram $out/bin/rofi-pass \
@@ -86,6 +92,8 @@ stdenv.mkDerivation {
       --set-default ROFI_PASS_CLIPBOARD_BACKEND ${
         if backend == "wayland" then "wl-clipboard" else "xclip"
       }
+
+    runHook postFixup
   '';
 
   passthru.updateScript = unstableGitUpdater { };
