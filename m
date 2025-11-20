From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.lkrg: modernise
Date: Thu, 20 Nov 2025 03:29:08 +0000
Message-ID: <463359.patch.b3ff25aebd3a@nixpkgs.nixlore.dev>
In-Reply-To: <463359@nixpkgs.nixlore.dev>
References: <463359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463359/commits/b3ff25aebd3aa79ccb076782e737c12308d47cfb
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lkrg/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/lkrg/default.nix b/pkgs/os-specific/linux/lkrg/default.nix
index 366b9c281061..734a8cef3f7f 100644
--- a/pkgs/os-specific/linux/lkrg/default.nix
+++ b/pkgs/os-specific/linux/lkrg/default.nix
@@ -43,13 +43,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "LKRG Linux Kernel module";
     longDescription = "LKRG performs runtime integrity checking of the Linux kernel and detection of security vulnerability exploits against the kernel.";
     homepage = "https://lkrg.org/";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ chivay ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ chivay ];
+    platforms = lib.platforms.linux;
     broken = kernel.kernelOlder "5.10" || isKernelRT;
   };
 })
