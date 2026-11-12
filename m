From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymupdf: fix cross-compilation
Date: Thu, 12 Nov 2026 14:31:43 +0000
Message-ID: <587217.patch.c337310dc966@nixpkgs.nixlore.dev>
In-Reply-To: <587217@nixpkgs.nixlore.dev>
References: <587217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587217/commits/c337310dc9662793cb821efc6ada37b3ae128980
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymupdf/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index 46fdffe6c327..2ee6f40a5dd7 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -77,11 +77,11 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "ret.append('swig==4.3.1')" "pass"
   '';
 
-  # `build_extension` passes arguments to `$LD` that are meant for `c++`.
-  # When `LD` is not set, `build_extension` falls back to using `c++` in `PATH`.
-  # See https://github.com/pymupdf/PyMuPDF/blob/1.26.6/pipcl.py#L1998 for details.
+  # pipcl's `build_extension` links with `$LD` and passes it compiler-driver
+  # arguments, falling back to a bare `c++` when `LD` is unset. Link with the
+  # (possibly target-prefixed) C++ compiler that pipcl already compiles with.
   preConfigure = ''
-    unset LD
+    export LD="$CXX"
   '';
 
   build-system = [
