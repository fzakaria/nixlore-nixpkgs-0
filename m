From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rtl_433: add patch for CVE-2026-117609
Date: Thu, 29 Oct 2026 15:51:21 +0000
Message-ID: <580565.patch.6f363615a5f6@nixpkgs.nixlore.dev>
In-Reply-To: <580565@nixpkgs.nixlore.dev>
References: <580565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580565/commits/6f363615a5f6f1c7039d29c2e20706ede2dedf61
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl_433/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/rt/rtl_433/package.nix b/pkgs/by-name/rt/rtl_433/package.nix
index c9020146272d..0e993d9ce9e1 100644
--- a/pkgs/by-name/rt/rtl_433/package.nix
+++ b/pkgs/by-name/rt/rtl_433/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   libusb1,
@@ -20,6 +21,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VDNXLx6OUBQkflKFHp1LP8N5g15o6vYg3P9XWgIoYIg=";
   };
 
+  patches = [
+    # upstream patches, remove with the next upgrade
+    (fetchpatch {
+      name = "CVE-2026-117609";
+      url = "https://github.com/merbanan/rtl_433/pull/3740.patch";
+      hash = "sha256-tXlEBVTGoQL8bUV66Gg0SClI6+nixDTG9P6DsOTjI4I=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
