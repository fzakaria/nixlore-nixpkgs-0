From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agorakit: 1.11 -> 1.11.4
Date: Tue, 17 Nov 2026 11:16:22 +0000
Message-ID: <589465.patch.2b294a9b4c10@nixpkgs.nixlore.dev>
In-Reply-To: <589465@nixpkgs.nixlore.dev>
References: <589465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589465/commits/2b294a9b4c10ca76f6e85b4342bc319bb2dc8015
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 66829320f08410b78db0ddf62e85ab3a337dc307)
---
 nixos/modules/services/web-apps/agorakit.nix |  2 +-
 pkgs/by-name/ag/agorakit/package.nix         | 22 +++++++++++++-------
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index 3910af35931a..96401120b4a7 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -35,7 +35,7 @@ in
   options.services.agorakit = {
     enable = mkEnableOption "agorakit";
 
-    phpPackage = mkPackageOption pkgs "php83" { };
+    phpPackage = mkPackageOption pkgs "php" { };
 
     user = mkOption {
       default = "agorakit";
diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index b97d5a7b1660..e0ed13ffb077 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -1,20 +1,21 @@
 {
   lib,
   fetchFromGitHub,
-  php83,
+  php,
   nix-update-script,
   dataDir ? "/var/lib/agorakit",
+  nixosTests,
 }:
 
-php83.buildComposerProject2 (finalAttrs: {
+php.buildComposerProject2 (finalAttrs: {
   pname = "agorakit";
-  version = "1.11";
+  version = "1.11.4";
 
   src = fetchFromGitHub {
     owner = "agorakit";
     repo = "agorakit";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-YCHszRi+atEkaM9bHncpRtQsuiS6P22yKSqYzXq8flk=";
+    sha256 = "sha256-1OLH65Hp9bmhqPFjU8K5xmMyWzqScjJDcuqpfZHQoSw=";
   };
 
   installPhase = ''
@@ -27,14 +28,21 @@ php83.buildComposerProject2 (finalAttrs: {
     runHook postInstall
   '';
 
-  vendorHash = "sha256-3Kxuvmb3eZN3ChW59b5rITgCe4NqPHIBHau1PBmxPis=";
+  vendorHash = "sha256-iwVmxsadA/HrNbJcsB1q21BINSSwPrBiwE3ztw/smvo=";
   composerStrictValidation = false;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = { inherit (nixosTests) agorakit; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Web-based, open-source groupware";
-    longDescription = "AgoraKit is web-based, open-source groupware for citizens' initiatives. By creating collaborative groups, people can discuss topics, organize events, store files and keep everyone updated as needed. AgoraKit is a forum, calendar, file manager and email notifier.";
+    longDescription = ''
+      AgoraKit is web-based, open-source groupware for citizens' initiatives.
+      By creating collaborative groups, people can discuss topics, organize events, store files and keep everyone updated as needed.
+      AgoraKit is a forum, calendar, file manager and email notifier.
+    '';
     homepage = "https://github.com/agorakit/agorakit";
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.all;
