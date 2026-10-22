From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: fix cross compilation
Date: Thu, 22 Oct 2026 19:51:38 +0000
Message-ID: <577514.patch.86fe0a62745d@nixpkgs.nixlore.dev>
In-Reply-To: <577514@nixpkgs.nixlore.dev>
References: <577514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577514/commits/86fe0a62745de53519c1c5095c2e6c987d304143
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redis/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 9f6dfd07b0a5..9d063625215f 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -46,6 +46,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-A9qp+PWQRuNy/xmv9KLM7/XAyL7Tzkyn0scpVCGngcc=";
   });
 
+  postPatch =
+    # tests/modules/Makefile hardcodes CC=gcc and LD=gcc on Linux, which breaks cross-compilation
+    # Use ?= so the environment CC is respected
+    # see https://github.com/redis/redis/issues/15395
+    # and https://github.com/redis/redis/pull/15458
+    ''
+      substituteInPlace tests/modules/Makefile \
+        --replace-fail 'CC = gcc' 'CC ?= gcc' \
+        --replace-fail 'LD = gcc' 'LD ?= gcc'
+    '';
+
   nativeBuildInputs = [
     pkg-config
     which
