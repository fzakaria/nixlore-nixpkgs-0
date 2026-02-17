From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-modelsearch: 1.1.1 -> 1.2.0
Date: Tue, 17 Feb 2026 03:41:39 +0000
Message-ID: <491263.patch.defa62d27e11@nixpkgs.nixlore.dev>
In-Reply-To: <491263@nixpkgs.nixlore.dev>
References: <491263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491263/commits/defa62d27e11c72d299bc4d11182f800a131f4a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-modelsearch/default.nix  | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/django-modelsearch/default.nix b/pkgs/development/python-modules/django-modelsearch/default.nix
index 73fd60e8d7be..81ac238c03ae 100644
--- a/pkgs/development/python-modules/django-modelsearch/default.nix
+++ b/pkgs/development/python-modules/django-modelsearch/default.nix
@@ -11,21 +11,19 @@
   django-tasks,
 
   # tests
-  pytest-django,
-  pytestCheckHook,
   django-modelcluster,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "modelsearch";
-  version = "1.1.1";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wagtail";
     repo = "django-modelsearch";
-    tag = "v${version}";
-    hash = "sha256-tjwVepI9mdrMbTtxfe6yNUrSHWKndGxv2lJ8AfyNcr0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zmurjjiJO6A/9XuGsGQcBWRX4NW9xVCFkCVRUk0Ziro=";
   };
 
   build-system = [
@@ -47,8 +45,8 @@ buildPythonPackage rec {
   meta = {
     description = "Index Django Models with Elasticsearch or OpenSearch and query them with the ORM";
     homepage = "https://github.com/wagtail/django-modelsearch";
-    changelog = "https://github.com/wagtail/django-modelsearch/releases/tag/${src.tag}";
+    changelog = "https://github.com/wagtail/django-modelsearch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
