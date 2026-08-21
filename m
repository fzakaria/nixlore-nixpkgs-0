From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/31] electron-source: fix build with node_openssl_path
Date: Fri, 21 Aug 2026 14:45:28 +0000
Message-ID: <555084.patch.bb51a4fe7377@nixpkgs.nixlore.dev>
In-Reply-To: <555084@nixpkgs.nixlore.dev>
References: <555084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555084/commits/bb51a4fe737756f5b893437fa36e1aa8bb06da5d
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using boringssl. It has been backported to version 41 and 42.

(cherry picked from commit b48b3d94a9c430895ee2eaf4e3016c5c39b35dab)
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
