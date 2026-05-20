From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macaulay2: change issue, add note
Date: Wed, 20 May 2026 21:45:27 +0000
Message-ID: <522395.patch.a97167618f51@nixpkgs.nixlore.dev>
In-Reply-To: <522395@nixpkgs.nixlore.dev>
References: <522395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522395/commits/a97167618f51dbe453a83e49e1b4f07950fe855e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macaulay2/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index d2fc7de8fc46..9c4221e64d8a 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -155,6 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Macaulay2/packages/DeterminantalRepresentations.m2 \
       --replace-fail "eps = 1e-15" "eps = 1e-14"
   ''
+  # TODO remove in v1.26.06 (see https://github.com/Macaulay2/M2/pull/4334)
   # ForeignFunctions.m2 uses `brew --prefix` to discover potential library paths,
   # which fails when Homebrew is not installed.
   # We patch it to return an empty path instead, which should be harmless
@@ -172,7 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--disable-download"
     "--enable-shared"
-    "--with-issue=nixos"
+    "--with-issue=Nix"
     "--with-boost-libdir=${boost}/lib"
     "--with-system-libs"
     "CPPFLAGS=-I${lib.getDev cddlib}/include/cddlib"
