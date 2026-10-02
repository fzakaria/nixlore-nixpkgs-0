From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libewf: fix same-architecture cross compilation
Date: Fri, 02 Oct 2026 06:25:52 +0000
Message-ID: <569313.patch.30dba16f24ae@nixpkgs.nixlore.dev>
In-Reply-To: <569313@nixpkgs.nixlore.dev>
References: <569313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569313/commits/30dba16f24aea699a3daf9b2409c4698819f29ce
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Autoconf determines cross compilation from differing build and host
triples. buildPlatform.canExecute hostPlatform remains true for
same-architecture crosses such as x86_64-linux-gnu to
x86_64-linux-musl, so the OpenSSL XTS runtime probe is not cached and
configure aborts.

Check whether buildPlatform and hostPlatform differ instead so all
cross builds receive the cached result.

Assisted-by: TraeCode (GPT-5)
---
 pkgs/by-name/li/libewf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libewf/package.nix b/pkgs/by-name/li/libewf/package.nix
index 179bbd1da2d3..eccdff0594fe 100644
--- a/pkgs/by-name/li/libewf/package.nix
+++ b/pkgs/by-name/li/libewf/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ bzip2 ];
 
   # cannot run test program while cross compiling
-  configureFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+  configureFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     "ac_cv_openssl_xts_duplicate_keys=yes"
   ];
 
