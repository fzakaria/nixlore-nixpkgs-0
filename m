From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.phx-class-registry: 5.1.1 -> 5.2.2
Date: Sat, 24 Oct 2026 21:38:33 +0000
Message-ID: <578517.patch.e84db6dc3552@nixpkgs.nixlore.dev>
In-Reply-To: <578517@nixpkgs.nixlore.dev>
References: <578517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578517/commits/e84db6dc35529f77ac9986c7bdd82b74f8eb3ffb
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched the build backend to hatchling.

Changelog: https://github.com/todofixthis/class-registry/releases/tag/5.2.2

Assisted-by: claude-opus-5-5
---
 .../python-modules/phx-class-registry/default.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
index ae61e8764eca..5d426defda9d 100644
--- a/pkgs/development/python-modules/phx-class-registry/default.nix
+++ b/pkgs/development/python-modules/phx-class-registry/default.nix
@@ -2,23 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "phx-class-registry";
-  version = "5.1.1";
+  version = "5.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "todofixthis";
     repo = "class-registry";
     tag = version;
-    hash = "sha256-MI63b77ydmhQSbtKovla7BCEUjLF43DW80VABjAVEI0=";
+    hash = "sha256-lZxnZiCR2ZhEUTKH8Udmcp6VvISregGSBmwt5cqdQqo=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
