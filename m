From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] pcre2: disable JIT for iOS
Date: Tue, 21 Apr 2026 14:27:32 +0000
Message-ID: <512100.patch.989b7a7d65eb@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/989b7a7d65eb54322aafcf25006c8bfcafaf6463
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iOS forbids writable+executable pages (W^X).
---
 pkgs/by-name/pc/pcre2/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pc/pcre2/package.nix b/pkgs/by-name/pc/pcre2/package.nix
index 084cf6589734..d2501347fb89 100644
--- a/pkgs/by-name/pc/pcre2/package.nix
+++ b/pkgs/by-name/pc/pcre2/package.nix
@@ -24,7 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-pcre2-16"
     "--enable-pcre2-32"
     # only enable jit on supported platforms which excludes Apple Silicon, see https://github.com/zherczeg/sljit/issues/51
-    "--enable-jit=${if stdenv.hostPlatform.isS390x then "no" else "auto"}"
+    # pthread_jit_write_protect_np is not available on iOS
+    "--enable-jit=${if stdenv.hostPlatform.isS390x || stdenv.hostPlatform.isiOS then "no" else "auto"}"
   ];
 
   outputs = [
