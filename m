From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] R: disable tcltk core test on darwin
Date: Wed, 12 Aug 2026 22:46:27 +0000
Message-ID: <552051.patch.35c83af8b8c4@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/35c83af8b8c49e100e4d6c2b1fbe48a6f7dd41da
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r/R/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
index 74a364fa494a..bf4ae229af48 100644
--- a/pkgs/by-name/r/R/package.nix
+++ b/pkgs/by-name/r/R/package.nix
@@ -122,6 +122,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "-install_name libR.dylib" "-install_name $out/lib/R/lib/libR.dylib"
     substituteInPlace tests/Examples/Makefile.in \
       --replace-fail "test-Examples: test-Examples-Base" "test-Examples:" # do not test the examples
+    substituteInPlace tests/reg-tests-1e.R \
+      --replace-fail 'require("tcltk")' 'F'
   '';
 
   dontDisableStatic = static;
