From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.supabase: 2.27.2 -> 2.28.0
Date: Thu, 26 Feb 2026 23:14:54 +0000
Message-ID: <494511.patch.89f6b2876cef@nixpkgs.nixlore.dev>
In-Reply-To: <494511@nixpkgs.nixlore.dev>
References: <494511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511/commits/89f6b2876cefae1ccee1f852ca54f3e9b43cd7f3
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/supabase/default.nix       | 36 ++++++++++++-------
 pkgs/top-level/python-packages.nix            |  4 ++-
 2 files changed, 26 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/supabase/default.nix b/pkgs/development/python-modules/supabase/default.nix
index e0daa7a83294..685a72ccbb20 100644
--- a/pkgs/development/python-modules/supabase/default.nix
+++ b/pkgs/development/python-modules/supabase/default.nix
@@ -2,50 +2,60 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
-  gotrue,
-  postgrest,
+  uv-build,
   realtime,
-  storage3,
-  supafunc,
+  supabase-functions,
+  supabase-auth,
+  postgrest,
   httpx,
+  yarl,
+  storage3,
   pytestCheckHook,
   python-dotenv,
   pytest-asyncio,
+  pytest-cov-stub,
 }:
 
 buildPythonPackage rec {
   pname = "supabase";
-  version = "2.27.2";
+  version = "2.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "supabase-py";
     tag = "v${version}";
-    hash = "sha256-TRATa+lDRm2MDuARXfBRWnWYUak8i1fW7rr5ujWN8TY=";
+    hash = "sha256-nK+IZRrKjNy84EC8krBvAZll5E0+jV3bLJh8qIVRElI=";
   };
 
-  build-system = [ poetry-core ];
+  sourceRoot = "${src.name}/src/supabase";
 
-  # FIXME remove for supabase >= 2.18.0
-  pythonRelaxDeps = true;
+  build-system = [ uv-build ];
+
+  doCheck = true;
 
   dependencies = [
-    postgrest
     realtime
-    gotrue
+    supabase-auth
+    supabase-functions
+    postgrest
     httpx
+    yarl
     storage3
-    supafunc
   ];
 
   nativeBuildInputs = [
     pytestCheckHook
     python-dotenv
     pytest-asyncio
+    pytest-cov-stub
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
+  '';
+
   pythonImportsCheck = [ "supabase" ];
 
   meta = {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd19136a6ac9..dd593c2bc094 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18529,7 +18529,9 @@ self: super: with self; {
 
   supabase = callPackage ../development/python-modules/supabase { };
 
-  supabase-functions = self.supafunc;
+  supabase-auth = callPackage ../development/python-modules/supabase-auth { };
+
+  supabase-functions = callPackage ../development/python-modules/supabase-functions { };
 
   supafunc = callPackage ../development/python-modules/supafunc { };
 
