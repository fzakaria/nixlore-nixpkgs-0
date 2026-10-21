From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] electron-source: fix build
Date: Wed, 21 Oct 2026 12:11:27 +0000
Message-ID: <576806.patch.71c9c7dea68e@nixpkgs.nixlore.dev>
In-Reply-To: <576806@nixpkgs.nixlore.dev>
References: <576806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576806/commits/71c9c7dea68e3547a64e36cdaef135488a312c0e
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New gn flags have all been backported to version 42 and 43.
https://github.com/electron/electron/commit/cb2bde2455a55ae8dc18b743f099209cda5cf345
---
 pkgs/development/tools/electron/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 2605a5484ebf..018dde1e2c50 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -227,6 +227,8 @@ in
     enable_linux_installer = false;
     enable_pdf_save_to_drive = false;
     node_openssl_path = "//third_party/boringssl";
+    node_v8_path = "//v8";
+    node_use_v8_platform = false;
   }
   // lib.optionalAttrs (lib.versionOlder info.version "43") {
     enterprise_cloud_content_analysis = false;
