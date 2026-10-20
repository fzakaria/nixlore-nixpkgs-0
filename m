From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.evdi: install module through modules_install
Date: Tue, 20 Oct 2026 13:32:33 +0000
Message-ID: <576405.patch.39c4b70560b1@nixpkgs.nixlore.dev>
In-Reply-To: <576405@nixpkgs.nixlore.dev>
References: <576405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576405/commits/39c4b70560b1bbe71a36c43de1b1e535f3af1c84
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use upstream's module install target so the module certificate is generated
automatically. This fixes module aggregation failing due to the missing
evdi.ko.cer.
---
 pkgs/os-specific/linux/evdi/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
index 723a496581a8..57e7e069f77c 100644
--- a/pkgs/os-specific/linux/evdi/default.nix
+++ b/pkgs/os-specific/linux/evdi/default.nix
@@ -52,6 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = kernelModuleMakeFlags ++ [
     "KVER=${kernel.modDirVersion}"
     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "DESTDIR=${placeholder "out"}"
+  ];
+
+  buildFlags = [ "module" ];
+
+  installFlags = [
+    "-C"
     "module"
   ];
 
@@ -61,11 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
     "fortify"
   ];
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 module/evdi.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/gpu/drm/evdi/evdi.ko
+  postInstall = ''
     install -Dm755 library/libevdi.so $out/lib/libevdi.so
-    runHook postInstall
   '';
 
   enableParallelBuilding = true;
