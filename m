From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volk: 3.1.2 -> 3.2.0
Date: Sat, 30 Aug 2025 10:34:03 +0000
Message-ID: <438575.patch.3869cd8efe96@nixpkgs.nixlore.dev>
In-Reply-To: <438575@nixpkgs.nixlore.dev>
References: <438575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438575/commits/3869cd8efe96356b8f928944b11d361b885d8e17
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gnuradio/volk/compare/v3.1.2...v3.2.0
---
 pkgs/by-name/vo/volk/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/vo/volk/package.nix b/pkgs/by-name/vo/volk/package.nix
index 21576eaccd80..97a962fbf738 100644
--- a/pkgs/by-name/vo/volk/package.nix
+++ b/pkgs/by-name/vo/volk/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   python3,
   enableModTool ? true,
@@ -10,22 +9,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "volk";
-  version = "3.1.2";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "gnuradio";
     repo = "volk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R1FT5sbl0fAAl6YIX5aD5CiQ/AjZkCSDPPQPiuy4WBY=";
+    hash = "sha256-9bURoGyjdNoKCcgGvZL9VygQqUQxOrwthp154Was2/s=";
     fetchSubmodules = true;
   };
-  patches = [
-    # https://github.com/gnuradio/volk/pull/766
-    (fetchpatch {
-      url = "https://github.com/gnuradio/volk/commit/e46771a739658b5483c25ee1203587bf07468c4d.patch";
-      hash = "sha256-33V6lA4Ch50o2E7HPUMQ2NPqHXx/i6FUbz3vIaQa9Wc=";
-    })
-  ];
 
   cmakeFlags = [ (lib.cmakeBool "ENABLE_MODTOOL" enableModTool) ];
 
