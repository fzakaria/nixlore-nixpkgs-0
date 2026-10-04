From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/38] php86Extensions.imagick: fix build
Date: Sun, 04 Oct 2026 22:07:41 +0000
Message-ID: <570303.patch.e82178611c6e@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/e82178611c6e55c71a622035af1f27166e3cbc8f
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/imagick/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/php-packages/imagick/default.nix b/pkgs/development/php-packages/imagick/default.nix
index 8b1e40cc033c..06270e048d22 100644
--- a/pkgs/development/php-packages/imagick/default.nix
+++ b/pkgs/development/php-packages/imagick/default.nix
@@ -1,6 +1,7 @@
 {
   buildPecl,
   lib,
+  fetchpatch,
   imagemagick,
   pkg-config,
   pcre2,
@@ -12,6 +13,15 @@ buildPecl {
   version = "3.8.1";
   hash = "sha256-OjWHwKUkwX0NrZZzoWC5DNd26DaDhHThc7VJ7YZDUu4=";
 
+  patches = [
+    # Support PHP 8.6, backported from upstream master
+    (fetchpatch {
+      name = "php86-offsetof.patch";
+      url = "https://github.com/Imagick/imagick/commit/b580a705e2c879924bfaee2e1ed3a93c9cb3fcfb.patch";
+      hash = "sha256-DOW/HuYJmXrkwHolvIPk3M1ikrCHKhHMeP9gJqanv+s=";
+    })
+  ];
+
   configureFlags = [ "--with-imagick=${imagemagick.dev}" ];
 
   depsBuildBuild = [ pkg-config ];
