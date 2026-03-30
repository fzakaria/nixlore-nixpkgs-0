From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecl: 24.5.10 -> 26.3.27
Date: Mon, 30 Mar 2026 18:44:19 +0000
Message-ID: <505072.patch.0d7d6d158330@nixpkgs.nixlore.dev>
In-Reply-To: <505072@nixpkgs.nixlore.dev>
References: <505072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505072/commits/0d7d6d1583309dfefebba215eb455cb33b243826
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ecl.common-lisp.dev/posts/ECL-26327-release.html

- Dropped GCC 15 patches are part of the release.
- write_error.patch no longer applies, but appears to be intended to
  resolve an issue that has been fixed years ago according to the bug
  tracker.
---
 pkgs/development/compilers/ecl/default.nix | 29 ++--------------------
 1 file changed, 2 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
index 9f7394d52ab6..b487be5d7dd0 100644
--- a/pkgs/development/compilers/ecl/default.nix
+++ b/pkgs/development/compilers/ecl/default.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "ecl";
-  version = "24.5.10";
+  version = "26.3.27";
 
   src = fetchurl {
     url = "https://common-lisp.net/project/ecl/static/files/release/ecl-${version}.tgz";
-    hash = "sha256-5Opluxhh4OSVOGv6i8ZzvQFOltPPnZHpA4+RQ1y+Yis=";
+    hash = "sha256-QW1XB78R0rPY0z1nkUGaeG5MxZrAzD7FBe5ZtRqfXJo=";
   };
 
   nativeBuildInputs = [
@@ -50,31 +50,6 @@ stdenv.mkDerivation rec {
     boehmgc
   ];
 
-  patches = [
-    # https://gitlab.com/embeddable-common-lisp/ecl/-/merge_requests/1
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/sagemath/sage/9.2/build/pkgs/ecl/patches/write_error.patch";
-      sha256 = "0hfxacpgn4919hg0mn4wf4m8r7y592r4gw7aqfnva7sckxi6w089";
-    })
-  ]
-  ++ lib.optionals stdenv.cc.isGNU [
-    # Fix gcc15 compat for downstream packages e.g. sage
-    # error: ‘bool’ cannot be defined via ‘typedef’
-    (fetchpatch {
-      url = "https://gitlab.com/embeddable-common-lisp/ecl/-/commit/1aec8f741f69fd736f020b7fe4d3afc33e60ae6a.patch";
-      sha256 = "sha256-/cA6iOOob0ATViQm5EwBbdin5peqRMjLPKa7RjkrJ94=";
-    })
-    # error: too many arguments to function 'fn'; expected 0, have 1
-    (fetchpatch {
-      url = "https://gitlab.com/embeddable-common-lisp/ecl/-/commit/5b4e9c4bbd7cce4a678eecd493e56c495490e8b5.patch";
-      sha256 = "sha256-QHxswFiW2rfDAQ98Sl+VVmyP4M/eIjJWQEcR/B+m398=";
-    })
-    (fetchpatch {
-      url = "https://gitlab.com/embeddable-common-lisp/ecl/-/commit/5ec9e02f6db9694dcdef7574036f1e320d64a8af.patch";
-      sha256 = "sha256-ZRah0IqOt6OQZGqlCq0RKiToyxsRXQEXAiSUGgqZnKU=";
-    })
-  ];
-
   configureFlags = [
     (if threadSupport then "--enable-threads" else "--disable-threads")
     "--with-gmp-incdir=${lib.getDev gmp}/include"
