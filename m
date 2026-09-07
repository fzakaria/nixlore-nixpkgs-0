From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chameleos: 0.2.0 -> 0.2.1
Date: Mon, 07 Sep 2026 01:05:30 +0000
Message-ID: <560734.patch.21d3516aee8e@nixpkgs.nixlore.dev>
In-Reply-To: <560734@nixpkgs.nixlore.dev>
References: <560734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560734/commits/21d3516aee8e590ac2b117b36a8cce0c93676461
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chameleos/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ch/chameleos/package.nix b/pkgs/by-name/ch/chameleos/package.nix
index e15d48b78e63..fb824ce37678 100644
--- a/pkgs/by-name/ch/chameleos/package.nix
+++ b/pkgs/by-name/ch/chameleos/package.nix
@@ -8,28 +8,26 @@
   wayland-protocols,
   libGL,
   vulkan-loader,
+  git,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chameleos";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "Treeniks";
     repo = "chameleos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jF4szo4+f7K+luhHVw4DQYte7E9S3A4qfnEzhN9uYyM=";
+    hash = "sha256-iIFUEUdnX+PtYAs5KRMn5c0vCuHRAkOxhP/PuveLC74=";
   };
 
-  cargoHash = "sha256-6LPu5Lvr9Gieu1l78RtsKr4WzxuPQEE3DPnR+01Luew=";
-
-  postPatch = ''
-    substituteInPlace build.rs --replace-fail '"git"' '"echo"'
-  '';
+  cargoHash = "sha256-3gy8X9QUIVFBpCtLDXL/7eDBEQHtRO8v1t8WnkzPyj4=";
 
   nativeBuildInputs = [
     pkg-config
     makeWrapper
+    git
   ];
 
   buildInputs = [
@@ -52,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Screen annotation tool for niri and Hyprland";
     homepage = "https://github.com/Treeniks/chameleos";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ lonerOrz ];
     mainProgram = "chameleos";
