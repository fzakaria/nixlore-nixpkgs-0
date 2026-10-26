From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.phx-class-registry: 5.1.1 -> 5.2.2
Date: Mon, 26 Oct 2026 09:02:42 +0000
Message-ID: <579147.patch.3b34b57b7e87@nixpkgs.nixlore.dev>
In-Reply-To: <579147@nixpkgs.nixlore.dev>
References: <579147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579147/commits/3b34b57b7e87b4c83cb441f0ecc20e0317bf49dc
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package was broken on hydra and local due to `pname` attr not matching
pyproject.toml name

* changelog: https://github.com/todofixthis/class-registry/releases/tag/5.2.2
* diff: https://github.com/todofixthis/class-registry/compare/5.1.1...5.2.2
---
 .../phx-class-registry/default.nix             | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
index 889e38139d2e..5c0439fa0eec 100644
--- a/pkgs/development/python-modules/phx-class-registry/default.nix
+++ b/pkgs/development/python-modules/phx-class-registry/default.nix
@@ -2,23 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
   pytestCheckHook,
-}:
 
-buildPythonPackage rec {
-  pname = "class-registry";
-  version = "5.1.1";
+  hatchling,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "phx-class-registry";
+  version = "5.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "todofixthis";
     repo = "class-registry";
-    tag = version;
-    hash = "sha256-MI63b77ydmhQSbtKovla7BCEUjLF43DW80VABjAVEI0=";
+    tag = finalAttrs.version;
+    hash = "sha256-lZxnZiCR2ZhEUTKH8Udmcp6VvISregGSBmwt5cqdQqo=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -30,4 +30,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
