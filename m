From: "programmerlexi" <lexi@reyer.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: change name of signed fwupd file
Date: Fri, 13 Feb 2026 12:51:44 +0000
Message-ID: <490104.patch.081365d23d40@nixpkgs.nixlore.dev>
In-Reply-To: <490104@nixpkgs.nixlore.dev>
References: <490104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490104/commits/081365d23d407a4e6b2bd93646d07c4147f4e455
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/limine/limine.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index ec504a43685d..def32f6707fc 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -475,9 +475,8 @@ in
         };
 
         script = ''
-          cp ${config.services.fwupd.package.fwupd-efi}/libexec/fwupd/efi/fwupd*.efi /run/fwupd-efi/
-          chmod +w /run/fwupd-efi/fwupd*.efi
-          ${lib.getExe cfg.secureBoot.sbctl} sign /run/fwupd-efi/fwupd*.efi
+          fwupd_efi=(${config.services.fwupd.package.fwupd-efi}/libexec/fwupd/efi/fwupd*.efi)
+          ${lib.getExe cfg.secureBoot.sbctl} sign -o /run/fwupd-efi/$(basename "$fwupd_efi").signed "$fwupd_efi"
         '';
       };
 
