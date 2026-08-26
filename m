From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reactivex: 4.1.0 -> 5.1.0
Date: Wed, 26 Aug 2026 07:36:03 +0000
Message-ID: <556666.patch.5f10a498658c@nixpkgs.nixlore.dev>
In-Reply-To: <556666@nixpkgs.nixlore.dev>
References: <556666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556666/commits/5f10a498658c69c0e1ea8a01f5ac9816d212f162
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ReactiveX/RxPY/compare/v4.1.0...v5.1.0

Changelog: https://github.com/ReactiveX/RxPY/releases/tag/v5.1.0
---
 .../python-modules/reactivex/default.nix      | 32 +++++--------------
 1 file changed, 8 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/reactivex/default.nix b/pkgs/development/python-modules/reactivex/default.nix
index 84cb4db4283a..429715e5d38a 100644
--- a/pkgs/development/python-modules/reactivex/default.nix
+++ b/pkgs/development/python-modules/reactivex/default.nix
@@ -2,35 +2,25 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
-  poetry-core,
+  hatchling,
   pytest-asyncio,
   pytestCheckHook,
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "reactivex";
-  version = "4.1.0";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ReactiveX";
     repo = "RxPY";
-    tag = "v${version}";
-    hash = "sha256-napPfp72gqy43UmkPu1/erhjmJbZypHZQikmjIFVBqA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wgUbZsHIqBSXVnFjYFosoj1FptAwHz3Lqz+rlAG/Zw4=";
   };
 
-  patches = [
-    # Upstream PR: https://github.com/ReactiveX/RxPY/pull/728
-    (fetchpatch {
-      name = "python-3.14.patch";
-      url = "https://github.com/ReactiveX/RxPY/commit/78f4a594ca2b0e27ad93ec0e1b1c0d56d5d6540d.patch";
-      hash = "sha256-1GQm/4BTd5ZnIqfEUSb0Ja3w0y1R9EoFpzwua7gpIzo=";
-    })
-  ];
-
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [ typing-extensions ];
 
@@ -39,19 +29,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  postPatch = ''
-    # Upstream doesn't set a version for their GitHub releases
-    substituteInPlace pyproject.toml \
-      --replace 'version = "0.0.0"' 'version = "${version}"'
-  '';
-
   pythonImportsCheck = [ "reactivex" ];
 
   meta = {
-    changelog = "https://github.com/ReactiveX/RxPY/releases/tag/${src.tag}";
     description = "Library for composing asynchronous and event-based programs";
     homepage = "https://github.com/ReactiveX/RxPY";
+    changelog = "https://github.com/ReactiveX/RxPY/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
