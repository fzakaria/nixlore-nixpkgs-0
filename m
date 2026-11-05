From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] faugus-launcher: remove lsfg-vk flatpak patching
Date: Thu, 05 Nov 2026 00:35:45 +0000
Message-ID: <583394.patch.cae857aec501@nixpkgs.nixlore.dev>
In-Reply-To: <583394@nixpkgs.nixlore.dev>
References: <583394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583394/commits/cae857aec501b10bfbb35a5feaadbcd53272a007
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faugus-launcher/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 2c66cd443f6f..b5bf23412b40 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -73,8 +73,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ''
   + lib.optionalString lsfgSupport ''
     substituteInPlace faugus/path_manager.py \
-      --replace-fail "/usr/lib/extensions/vulkan/lsfgvk/lib/liblsfg-vk.so" "${lsfg-vk}/lib/liblsfg-vk.so" \
-      --replace-fail "/usr/lib/liblsfg-vk-layer.so" "${lsfg-vk}/lib/liblsfg-vk-layer.so"
+      --replace-fail "/usr/lib/liblsfg-vk-layer.so" "${lib.getLib lsfg-vk}/lib/liblsfg-vk-layer.so"
   '';
 
   preFixup = ''
