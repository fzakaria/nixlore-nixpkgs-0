From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.supabase: 2.16.0 -> 2.17.0
Date: Wed, 27 Aug 2025 04:49:28 +0000
Message-ID: <437387.patch.6b2cb6aec7eb@nixpkgs.nixlore.dev>
In-Reply-To: <437387@nixpkgs.nixlore.dev>
References: <437387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437387/commits/6b2cb6aec7ebbb5c6631d84da1ceca6511aff645
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/supabase/supabase-py/compare/v2.16.0...v2.17.0
---
 .../development/python-modules/supabase/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/supabase/default.nix b/pkgs/development/python-modules/supabase/default.nix
index 2705864279f4..dfb3c813f430 100644
--- a/pkgs/development/python-modules/supabase/default.nix
+++ b/pkgs/development/python-modules/supabase/default.nix
@@ -12,31 +12,32 @@
   pytestCheckHook,
   python-dotenv,
   pytest-asyncio,
-  pydantic,
 }:
 
 buildPythonPackage rec {
   pname = "supabase";
-  version = "2.16.0";
+  version = "2.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "supabase-py";
     rev = "v${version}";
-    hash = "sha256-n+LVC4R9m/BKID9wLEMw/y/2I589TUXTygSIPfTZwB8=";
+    hash = "sha256-psfDs5BCtUjyPsfLwksNvzLmUKmYDvmxKIDPQE/NmQU=";
   };
 
   build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  # FIXME remove for supabase >= 2.18.0
+  pythonRelaxDeps = true;
+
+  dependencies = [
     postgrest-py
     realtime
     gotrue
     httpx
     storage3
     supafunc
-    pydantic
   ];
 
   nativeBuildInputs = [
@@ -47,8 +48,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "supabase" ];
 
-  doCheck = true;
-
   meta = {
     homepage = "https://github.com/supabase/supabase-py";
     license = lib.licenses.mit;
