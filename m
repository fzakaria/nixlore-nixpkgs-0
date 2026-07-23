From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] electron-source: fix build with node_openssl_path
Date: Thu, 23 Jul 2026 12:51:06 +0000
Message-ID: <544849.patch.b48b3d94a9c4@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849/commits/b48b3d94a9c430895ee2eaf4e3016c5c39b35dab
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using boringssl. It has been backported to version 41 and 42.
---
 pkgs/development/tools/electron/common.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 33d0ef16b06a..15b6c1d67e6f 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -231,13 +231,11 @@ in
     v8_expose_public_symbols = true;
     enable_linux_installer = false;
     enable_pdf_save_to_drive = false;
+    node_openssl_path = "//third_party/boringssl";
   }
   // lib.optionalAttrs (lib.versionOlder info.version "43") {
     enterprise_cloud_content_analysis = false;
   }
-  // lib.optionalAttrs (lib.versionAtLeast info.version "43") {
-    node_openssl_path = "//third_party/boringssl";
-  }
   // {
 
     # other
