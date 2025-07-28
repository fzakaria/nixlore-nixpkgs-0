From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owl-lisp: Use dash for tests
Date: Mon, 28 Jul 2025 07:59:26 +0000
Message-ID: <429029.patch.95632ac02fdd@nixpkgs.nixlore.dev>
In-Reply-To: <429029@nixpkgs.nixlore.dev>
References: <429029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429029/commits/95632ac02fdddae4b92cd7799bf4732dbe607d29
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-linux the test fail to terminate, with bash printing a
message like this over and over again:

tests/run: line 63: wait: pid 105 is not a child of this shell

Running in GDB reveals that the is stuck in an infinite loop in
wait_for_background_pids waiting for a child that is no longer there,
suggesting that it's a bug in Bash.

Work around it for now by running tests in DASH instead.
---
 pkgs/by-name/ow/owl-lisp/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owl-lisp/package.nix b/pkgs/by-name/ow/owl-lisp/package.nix
index babd94dc0b3d..1953285e83ea 100644
--- a/pkgs/by-name/ow/owl-lisp/package.nix
+++ b/pkgs/by-name/ow/owl-lisp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   which,
+  dash,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,7 +17,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-GfvOkYLo8fgAvGuUa59hDy+sWJSwyntwqMO8TAK/lUo=";
   };
 
-  nativeBuildInputs = [ which ];
+  nativeBuildInputs = [
+    which
+    dash
+  ];
+
+  # Tests fail with bash, replacing with dash seems to work around it
+  # FIXME: Why?
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'sh tests/run' 'dash tests/run'
+  '';
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
