From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroaring: Override Cython version for tests/build
Date: Wed, 17 Sep 2025 12:42:08 +0000
Message-ID: <443730.patch.1a692a1d1c69@nixpkgs.nixlore.dev>
In-Reply-To: <443730@nixpkgs.nixlore.dev>
References: <443730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443730/commits/1a692a1d1c6939b8918f6968436f66afdd2f5cb6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `pyroaring` upstream have a constraint against `cython` v3.1.x, which
  means we need to stick to `cython` v3.0.12.
   - This is due to a few tests failing with newer `cython` versions.

- It affects `buildstream` and `python3Packages.buildstream-plugins` in
  Nixpkgs, which is why I have implemented this quick workaround to
  make `pyroaring` use a older version of `cython`.

(cherry picked from commit 76f6cf67eee50374b015439de94797ac7954592d)
---
 pkgs/development/python-modules/pyroaring/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
index fd39cf6b688e..3b74e2981487 100644
--- a/pkgs/development/python-modules/pyroaring/default.nix
+++ b/pkgs/development/python-modules/pyroaring/default.nix
@@ -21,7 +21,16 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    cython
+    (cython.overrideAttrs (rec {
+      name = "cython";
+      version = "3.0.12";
+      src = fetchFromGitHub {
+        owner = "cython";
+        repo = "cython";
+        tag = version;
+        hash = "sha256-clJXjQb6rVECirKRUGX0vD5a6LILzPwNo7+6KKYs2pI=";
+      };
+    }))
     setuptools
   ];
 
