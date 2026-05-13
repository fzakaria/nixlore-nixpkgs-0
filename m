From: "alper-han" <89567766+alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crossmacro: align package and module with upstream
Date: Wed, 13 May 2026 03:30:25 +0000
Message-ID: <519633.patch.8c94aa97a8e5@nixpkgs.nixlore.dev>
In-Reply-To: <519633@nixpkgs.nixlore.dev>
References: <519633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519633/commits/8c94aa97a8e5a68e31d3794951a30647299a035f
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/crossmacro.nix |  8 ++++----
 pkgs/by-name/cr/crossmacro/package.nix         | 11 ++++++-----
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/desktops/crossmacro.nix b/nixos/modules/services/desktops/crossmacro.nix
index d727c1210654..1012f9cc880f 100644
--- a/nixos/modules/services/desktops/crossmacro.nix
+++ b/nixos/modules/services/desktops/crossmacro.nix
@@ -64,9 +64,9 @@ in
       // {
         crossmacro = {
           isSystemUser = true;
-          group = "input";
+          group = "crossmacro";
           extraGroups = [
-            "crossmacro"
+            "input"
             "uinput"
           ];
           description = "CrossMacro Input Daemon User";
@@ -93,12 +93,12 @@ in
       serviceConfig = {
         Type = "notify";
         User = "crossmacro";
-        Group = "input";
+        Group = "crossmacro";
         ExecStart = lib.getExe cfg.daemonPackage;
         Restart = "always";
         RestartSec = 5;
         RuntimeDirectory = "crossmacro";
-        RuntimeDirectoryMode = "0755";
+        RuntimeDirectoryMode = "0750";
         CapabilityBoundingSet = [
           "CAP_SYS_ADMIN"
           "CAP_SETUID"
diff --git a/pkgs/by-name/cr/crossmacro/package.nix b/pkgs/by-name/cr/crossmacro/package.nix
index 7ce53fca1090..7aebef90e69d 100644
--- a/pkgs/by-name/cr/crossmacro/package.nix
+++ b/pkgs/by-name/cr/crossmacro/package.nix
@@ -3,6 +3,7 @@
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
+  installShellFiles,
   nix-update-script,
   fontconfig,
   freetype,
@@ -14,8 +15,6 @@
   libxcursor,
   libxext,
   libxrandr,
-  libxrender,
-  libxfixes,
   libxtst,
   libglvnd,
   mesa,
@@ -66,8 +65,6 @@ buildDotnetModule rec {
     libxcursor
     libxext
     libxrandr
-    libxrender
-    libxfixes
     libxtst
     glib
     libglvnd
@@ -76,7 +73,11 @@ buildDotnetModule rec {
     libxkbcommon
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   postInstall = ''
+    installManPage docs/man/crossmacro.1
+
     install -Dm644 scripts/assets/CrossMacro.desktop $out/share/applications/crossmacro.desktop
 
     for size in 16 32 48 64 128 256 512; do
@@ -97,7 +98,7 @@ buildDotnetModule rec {
     description = "Cross-platform mouse and keyboard macro recorder and player";
     homepage = "https://github.com/alper-han/CrossMacro";
     changelog = "https://github.com/alper-han/CrossMacro/releases/tag/v${version}";
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     mainProgram = "crossmacro";
     maintainers = with lib.maintainers; [ alper-han ];
