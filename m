From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.monty: remove ci-only optional dependencies
Date: Tue, 18 Aug 2026 18:10:11 +0000
Message-ID: <554003.patch.2da6b0b786f3@nixpkgs.nixlore.dev>
In-Reply-To: <554003@nixpkgs.nixlore.dev>
References: <554003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554003/commits/2da6b0b786f347e8aadddb7477a5580748d9b8e5
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/monty/default.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
index 1fc1a269a5d8..f5a43c1e12a1 100644
--- a/pkgs/development/python-modules/monty/default.nix
+++ b/pkgs/development/python-modules/monty/default.nix
@@ -16,24 +16,19 @@
   invoke,
   ipython,
   msgpack,
-  mypy,
   myst-parser,
   orjson,
   pandas,
   pint,
   pydantic,
   pymongo,
-  pytest,
-  pytest-cov,
   requests,
   roman-numerals,
-  ruff,
   sphinx,
   sphinx-markdown-builder,
   sphinx-rtd-theme,
   torch,
   tqdm,
-  uv,
 
   # tests
   pytestCheckHook,
@@ -63,14 +58,6 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = rec {
-    ci = [
-      mypy
-      pytest
-      pytest-cov
-      ruff
-      uv
-    ]
-    ++ optional;
     dev = [ ipython ];
     docs = [
       sphinx
