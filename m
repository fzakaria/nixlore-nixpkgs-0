From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidfuzz: 3.14.6 -> 3.14.7
Date: Wed, 02 Dec 2026 17:09:22 +0000
Message-ID: <596711.patch.b7962740382f@nixpkgs.nixlore.dev>
In-Reply-To: <596711@nixpkgs.nixlore.dev>
References: <596711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596711/commits/b7962740382f8509ec0dac79ff06537bbc7e41b5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rapidfuzz/RapidFuzz/compare/v3.14.6...v3.14.7-1

Changelog: https://github.com/rapidfuzz/RapidFuzz/blob/v3.14.7-1/CHANGELOG.rst
---
 .../development/python-modules/rapidfuzz/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index e4a589f5f15b..ad3f84b4e2fc 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -18,23 +18,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rapidfuzz";
-  version = "3.14.6";
+  version = "3.14.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "RapidFuzz";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-yE0YH7WVjULPoxAp5keYIy5/kzdDxpWyHFSMObtCiXA=";
+    tag = "v${finalAttrs.version}-1";
+    hash = "sha256-QBfYHGuWdLisG7tvE/c1Fo+Cz7C+EjfQ2uZTXURtomc=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "Cython >=3.1.6, <3.3.0" "Cython >=3.1.6"
-
-    # https://github.com/rapidfuzz/RapidFuzz/commit/377d0c0ace35bbb4683180ebf110414dfff11abb
-    substituteInPlace tests/distance/test_init.py \
-      --replace-fail 'str_len = 2**32' 'str_len = 2**32 - 1'
+      --replace-fail "Cython >=3.1.6, <3.4.0" "Cython >=3.1.6"
   '';
 
   build-system = [
