From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefect: 3.9.0 -> 3.9.1 fixes the runtime
Date: Sat, 07 Nov 2026 17:05:51 +0000
Message-ID: <584578.patch.c5d1d5a5c769@nixpkgs.nixlore.dev>
In-Reply-To: <584578@nixpkgs.nixlore.dev>
References: <584578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584578/commits/c5d1d5a5c769fdada4d3dd203019f78a4e899a94
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prefect/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 56ef64d48bbe..0ae152b0f760 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -92,20 +92,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prefect";
-  version = "3.9.0";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PrefectHQ";
     repo = "prefect";
     tag = finalAttrs.version;
-    hash = "sha256-RVcUkRauNZW3zU5SA1SMVGMYDyLTv2r8PuQeP5wvDDg=";
+    hash = "sha256-P99agVyJ7frOKP8JI4ZiGkd3WaV7mmPVCCrvK1yAxxQ=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail \
-        'default-version = "3.6.24+nogit"' \
+        'default-version = "3.9.0+nogit"' \
         'default-version = "${finalAttrs.version}"'
   ''
   + lib.optionalString finalAttrs.finalPackage.doCheck ''
@@ -120,7 +120,6 @@ buildPythonPackage (finalAttrs: {
     "certifi"
     "python-slugify"
     "websockets"
-    "whenever"
   ];
 
   nativeBuildInputs = [
