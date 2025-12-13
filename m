From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallia: 2.0.0b2 -> 2.0.0b3
Date: Sat, 13 Dec 2025 09:11:22 +0000
Message-ID: <470392.patch.785d467df351@nixpkgs.nixlore.dev>
In-Reply-To: <470392@nixpkgs.nixlore.dev>
References: <470392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470392/commits/785d467df35119f42424dfeb2805f34d1e00977e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Fraunhofer-AISEC/gallia/releases/tag/v2.0.0b3
---
 pkgs/by-name/ga/gallia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gallia/package.nix b/pkgs/by-name/ga/gallia/package.nix
index 450cf2b27a68..5e6ca441d6c2 100644
--- a/pkgs/by-name/ga/gallia/package.nix
+++ b/pkgs/by-name/ga/gallia/package.nix
@@ -8,19 +8,19 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gallia";
-  version = "2.0.0b2";
+  version = "2.0.0b3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Fraunhofer-AISEC";
     repo = "gallia";
     tag = "v${version}";
-    hash = "sha256-CZsVd9ob4FHC9KeepK7OHWatVTJUiJEjqtaylhD+yS0=";
+    hash = "sha256-/ql2EORU1oqZ/+90F0FFfRVdv6Esa5UqfaasLE4wf8k=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.11,<0.9.0" "uv_build"
+      --replace-fail "uv_build>=0.9.11,<0.10.0" "uv_build"
   '';
 
   pythonRelaxDeps = [ "pydantic" ];
