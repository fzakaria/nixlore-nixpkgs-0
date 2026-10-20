From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] electron-source: fix build
Date: Tue, 20 Oct 2026 17:22:32 +0000
Message-ID: <576479.patch.35d6fab91666@nixpkgs.nixlore.dev>
In-Reply-To: <576479@nixpkgs.nixlore.dev>
References: <576479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576479/commits/35d6fab916661b475deb0bcf20774de77c9d97f3
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New gn flags have all been backported to version 42 and 43.
https://github.com/electron/electron/commit/cb2bde2455a55ae8dc18b743f099209cda5cf345

(cherry picked from commit 71c9c7dea68e3547a64e36cdaef135488a312c0e)
---
 pkgs/development/tools/electron/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index b81bf1e36318..fada867d213a 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -225,6 +225,8 @@ in
     enable_linux_installer = false;
     enable_pdf_save_to_drive = false;
     node_openssl_path = "//third_party/boringssl";
+    node_v8_path = "//v8";
+    node_use_v8_platform = false;
   }
   // lib.optionalAttrs (lib.versionOlder info.version "43") {
     enterprise_cloud_content_analysis = false;
