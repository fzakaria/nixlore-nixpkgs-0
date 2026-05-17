From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.charset-normalizer: provide ast-serialize build dep
Date: Sun, 17 May 2026 21:10:59 +0000
Message-ID: <521373.patch.73599831a40b@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/73599831a40bdf3e1e777de1721a73d446239d99
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that mypy requires ast-serialize at build time, charset-normalizer
wants it too.
---
 .../python-modules/charset-normalizer/default.nix           | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index da6efe28e397..7454c0643eb1 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   isPyPy,
+  ast-serialize,
   mypy,
   pytestCheckHook,
   requests,
@@ -31,7 +32,10 @@ buildPythonPackage rec {
   build-system = [
     setuptools
   ]
-  ++ lib.optional (withMypyc) mypy;
+  ++ lib.optionals withMypyc [
+    ast-serialize
+    mypy
+  ];
 
   env.CHARSET_NORMALIZER_USE_MYPYC = lib.optionalString withMypyc "1";
 
