From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dirty-equals: fix tests
Date: Fri, 24 Jul 2026 23:11:19 +0000
Message-ID: <545428.patch.7eb51f62c763@nixpkgs.nixlore.dev>
In-Reply-To: <545428@nixpkgs.nixlore.dev>
References: <545428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545428/commits/7eb51f62c763c580d4fdf70c01966099fda2bc40
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests were not actually enabled with overrideAttrs instead
of overridePythonAttrs.

Enabling them exposed a failure.
---
 pkgs/development/python-modules/dirty-equals/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dirty-equals/default.nix b/pkgs/development/python-modules/dirty-equals/default.nix
index 41281df75b36..ff085567ec7c 100644
--- a/pkgs/development/python-modules/dirty-equals/default.nix
+++ b/pkgs/development/python-modules/dirty-equals/default.nix
@@ -22,13 +22,19 @@ let
       hash = "sha256-JFKWrbMdxhvSBbjQ+S9HPW87CK+5ZZiXHg8Wltlv2YY=";
     };
 
+    postPatch = ''
+      # Fix pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated.
+      substituteInPlace tests/test_docs.py \
+        --replace-fail "examples," "list(examples),"
+    '';
+
     build-system = [ hatchling ];
 
     dependencies = [ pytz ];
 
     doCheck = false;
 
-    passthru.tests.pytest = dirty-equals.overrideAttrs { doCheck = true; };
+    passthru.tests.pytest = dirty-equals.overridePythonAttrs { doCheck = true; };
 
     nativeCheckInputs = [
       pydantic
