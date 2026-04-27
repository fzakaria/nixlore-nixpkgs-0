From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] stump: switch to source based pdfium
Date: Mon, 27 Apr 2026 04:31:53 +0000
Message-ID: <513864.patch.357faf53e473@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864/commits/357faf53e473fa6b21c500a63cf8785388e94032
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stump/package.nix b/pkgs/by-name/st/stump/package.nix
index 7303b38e039f..e3dc64d4d1a1 100644
--- a/pkgs/by-name/st/stump/package.nix
+++ b/pkgs/by-name/st/stump/package.nix
@@ -7,7 +7,7 @@
   yarnConfigHook,
   rustPlatform,
   nodejs,
-  pdfium-binaries,
+  pdfium,
   openssl,
   dbus,
   glib,
@@ -98,7 +98,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --set-default STUMP_CLIENT_DIR ${finalAttrs.frontend} \
       --set-default STUMP_PORT 10001 \
       --set-default STUMP_PROFILE release \
-      --set-default PDFIUM_PATH ${pdfium-binaries}/lib/libpdfium.so \
+      --set-default PDFIUM_PATH ${pdfium}/lib/libpdfium.so \
       --set-default API_VERSION v1
   '';
 
