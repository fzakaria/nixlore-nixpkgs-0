From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxPackages.rtl8821cu: migrate to buildKernelModule
Date: Mon, 15 Sep 2025 10:53:52 +0000
Message-ID: <443122.patch.492fe0cf9646@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122/commits/492fe0cf9646c090b83493ba6e0a52538a926657
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 add update script
---
 pkgs/os-specific/linux/rtl8821cu/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8821cu/default.nix b/pkgs/os-specific/linux/rtl8821cu/default.nix
index 8e8bbf421bff..6b8b83cdc499 100644
--- a/pkgs/os-specific/linux/rtl8821cu/default.nix
+++ b/pkgs/os-specific/linux/rtl8821cu/default.nix
@@ -1,15 +1,16 @@
 {
   lib,
-  stdenv,
+  buildKernelModule,
   fetchFromGitHub,
   kernel,
   kernelModuleMakeFlags,
   bc,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation {
+buildKernelModule {
   pname = "rtl8821cu";
-  version = "${kernel.version}-unstable-2025-05-08";
+  version = "unstable-2025-05-08";
 
   src = fetchFromGitHub {
     owner = "morrownr";
@@ -18,9 +19,7 @@ stdenv.mkDerivation {
     hash = "sha256-ExT7ONQeejFoMwUUXKua7wMnRi+3IYayLmlWIEWteK4=";
   };
 
-  hardeningDisable = [ "pic" ];
-
-  nativeBuildInputs = [ bc ] ++ kernel.moduleBuildDependencies;
+  nativeBuildInputs = [ bc ];
   makeFlags = kernelModuleMakeFlags;
 
   prePatch = ''
@@ -34,13 +33,12 @@ stdenv.mkDerivation {
     mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
   '';
 
-  enableParallelBuilding = true;
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = with lib; {
     description = "Realtek rtl8821cu driver";
     homepage = "https://github.com/morrownr/8821cu-20210916";
     license = licenses.gpl2Only;
-    platforms = platforms.linux;
     maintainers = [ maintainers.contrun ];
   };
 }
