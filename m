From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.llama-index-workflows: 2.11.1 -> 2.11.5
Date: Sun, 14 Dec 2025 20:27:00 +0000
Message-ID: <470835.patch.8a67f9b2b8ef@nixpkgs.nixlore.dev>
In-Reply-To: <470835@nixpkgs.nixlore.dev>
References: <470835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470835/commits/8a67f9b2b8efcf9c58c6cd48691674110cc5dde2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-workflows/default.nix               | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-workflows/default.nix b/pkgs/development/python-modules/llama-index-workflows/default.nix
index 1f9beeb3e353..e618a8843b19 100644
--- a/pkgs/development/python-modules/llama-index-workflows/default.nix
+++ b/pkgs/development/python-modules/llama-index-workflows/default.nix
@@ -3,25 +3,28 @@
   buildPythonPackage,
   eval-type-backport,
   fetchPypi,
-  hatchling,
+  uv-build,
   llama-index-instrumentation,
   pydantic,
 }:
 
 buildPythonPackage rec {
   pname = "llama-index-workflows";
-  version = "2.11.1";
+  version = "2.11.5";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_workflows";
     inherit version;
-    hash = "sha256-BG9BRshG9UFl91B8XkZsL1lINJ9UElyUUFY0OgC/pCs=";
+    hash = "sha256-3vumxRaanJhv4G3Z8+5eGmzF9Yx3ZgXARYuqClXwdkM=";
   };
 
-  pythonRelaxDeps = [ "pydantic" ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.10,<0.10.0" "uv_build"
+  '';
 
-  build-system = [ hatchling ];
+  build-system = [ uv-build ];
 
   dependencies = [
     eval-type-backport
