From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] groff: fix build on Darwin
Date: Wed, 08 Apr 2026 01:08:14 +0000
Message-ID: <507771.patch.01e392b85249@nixpkgs.nixlore.dev>
In-Reply-To: <507771@nixpkgs.nixlore.dev>
References: <507771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507771/commits/01e392b85249d95e4ab2433eb69a9ea0759d7492
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groff/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
index 8c56fe673d0d..df39f833e3b3 100644
--- a/pkgs/by-name/gr/groff/package.nix
+++ b/pkgs/by-name/gr/groff/package.nix
@@ -104,6 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
     "ac_cv_path_PERL=${buildPackages.perl}/bin/perl"
     "--enable-year2038"
   ]
+  ++ lib.optionals (stdenv.cc.isClang) [
+    "CFLAGS=-std=gnu11" # https://github.com/NixOS/nixpkgs/pull/481765
+  ]
   ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     "gl_cv_func_signbit=yes"
   ]
