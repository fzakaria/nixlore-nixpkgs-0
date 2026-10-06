From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copier-template-tester: 2.2.0 -> 3.0.0
Date: Tue, 06 Oct 2026 12:07:38 +0000
Message-ID: <570856.patch.62e4eb77d188@nixpkgs.nixlore.dev>
In-Reply-To: <570856@nixpkgs.nixlore.dev>
References: <570856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570856/commits/62e4eb77d188ee490a4e50c4eec35807dc75be31
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch from poetry-core to uv_build to match the new upstream build
backend. Requires corallium >= 2.3.0, satisfied by the previous commit.
Notable change: every output directory is emptied before rendering, so
the first run after upgrading shows a real diff for templates using
_skip_if_exists.

https://github.com/KyleKing/copier-template-tester/releases/tag/3.0.0

Assisted-by: Goose + GLM 5.3 Flash
---
 .../python-modules/copier-template-tester/default.nix  | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/copier-template-tester/default.nix b/pkgs/development/python-modules/copier-template-tester/default.nix
index 636c90b83140..8b351e140cb9 100644
--- a/pkgs/development/python-modules/copier-template-tester/default.nix
+++ b/pkgs/development/python-modules/copier-template-tester/default.nix
@@ -4,24 +4,22 @@
   corallium,
   fetchFromGitHub,
   lib,
-  poetry-core,
-  poetry-dynamic-versioning,
+  uv-build,
 }:
 buildPythonPackage rec {
   pname = "copier-template-tester";
-  version = "2.2.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KyleKing";
     repo = "copier-template-tester";
     tag = version;
-    hash = "sha256-n/39Gl4q24QKfVFaeeqqu0AQt2jRSRrcnEOFRHQ+SQE=";
+    hash = "sha256-eWTrrvZGucHYJVZfhCZSJJQGSqhXLSf8Rp4ZPsGxsIw=";
   };
 
   build-system = [
-    poetry-core
-    poetry-dynamic-versioning
+    uv-build
   ];
 
   dependencies = [
