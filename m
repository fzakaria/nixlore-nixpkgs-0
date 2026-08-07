From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] gbenchmark: constrain `-Wno-error=c2y-extensions` to `clang
Date: Fri, 07 Aug 2026 14:52:07 +0000
Message-ID: <550199.patch.6877b48880a0@nixpkgs.nixlore.dev>
In-Reply-To: <550199@nixpkgs.nixlore.dev>
References: <550199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550199/commits/6877b48880a0791553908e90c6e2824023595b15
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `gbencmark` will fail the build on upcoming `gcc-17`
as:

    cc1plus: error: ‘-Wno-error=c2y-extensions’: no option ‘-Wc2y-extensions’; did you mean ‘-Wc++20-extensions’?
    ninja: build stopped: subcommand failed.

This happens because `gcc` never suported `-Wc2y-extensions` and `gcc-17`
not fails on unrecognized `-W` flags.
---
 pkgs/by-name/gb/gbenchmark/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gb/gbenchmark/package.nix b/pkgs/by-name/gb/gbenchmark/package.nix
index 0c9e020871ed..fffc36fdfbbf 100644
--- a/pkgs/by-name/gb/gbenchmark/package.nix
+++ b/pkgs/by-name/gb/gbenchmark/package.nix
@@ -53,9 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     # This might be a problem with our Clang, as it does not reproduce
     # with Xcode, but we just work around it by silencing the warning.
     NIX_CFLAGS_COMPILE = lib.join " " (
-      [
-        "-Wno-error=c2y-extensions"
-      ]
+      lib.optional stdenv.cc.isClang "-Wno-error=c2y-extensions"
       ++ lib.optional stdenv.cc.isClang "-Wno-c++17-attribute-extensions"
     );
   }
