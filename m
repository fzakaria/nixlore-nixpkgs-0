From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper-flash: fix build
Date: Fri, 15 Aug 2025 22:25:50 +0000
Message-ID: <434093.patch.1452b7b1b987@nixpkgs.nixlore.dev>
In-Reply-To: <434093@nixpkgs.nixlore.dev>
References: <434093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434093/commits/1452b7b1b987ba87fe37bae08f63955f1e3f3ac2
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the build fails with:

> SC2068 (error): Double quote array expansions to avoid re-splitting elements.
---
 pkgs/servers/klipper/klipper-flash.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/klipper/klipper-flash.nix b/pkgs/servers/klipper/klipper-flash.nix
index 95f8a261ebcd..78ba90218953 100644
--- a/pkgs/servers/klipper/klipper-flash.nix
+++ b/pkgs/servers/klipper/klipper-flash.nix
@@ -38,7 +38,7 @@ writeShellApplication {
     if matchBoard != null && matchPlatform != null then
       ''
         pushd ${klipper-firmware}
-        ${klipper}/lib/scripts/flash_usb.py -t ${matchBoard} -d ${flashDevice} ${klipper-firmware}/klipper.bin $@
+        ${klipper}/lib/scripts/flash_usb.py -t ${matchBoard} -d ${flashDevice} ${klipper-firmware}/klipper.bin "$@"
         popd
       ''
     else
