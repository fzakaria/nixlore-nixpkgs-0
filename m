From: "vicgeentor" <github@vicgeentor.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.acer-wmi-battery: fix kernel module not loading
Date: Thu, 15 Oct 2026 15:16:03 +0000
Message-ID: <574499.patch.40bb5a55028e@nixpkgs.nixlore.dev>
In-Reply-To: <574499@nixpkgs.nixlore.dev>
References: <574499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574499/commits/40bb5a55028e17f74f65ee59eedb2c3a050c07be
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/acer-wmi-battery/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/acer-wmi-battery/default.nix b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
index 471a9c3f0b4d..12e9d6536dfc 100644
--- a/pkgs/os-specific/linux/acer-wmi-battery/default.nix
+++ b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
@@ -33,8 +33,7 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    find . -name '*.ko' -exec xz -f {} \;
-    install -Dm444 -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86 *.ko.xz
+    install -Dm444 -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86 *.ko
 
     runHook postInstall
   '';
