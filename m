From: "Jonas Franke" <info@jonasfranke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jinja2-cli: 0.8.2 -> 1.0.1
Date: Wed, 09 Dec 2026 12:10:22 +0000
Message-ID: <599798.patch.b12d2303fdfb@nixpkgs.nixlore.dev>
In-Reply-To: <599798@nixpkgs.nixlore.dev>
References: <599798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599798/commits/b12d2303fdfb70eb73b7248e5fe5cda0058e933d
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5 Medium
---
 pkgs/by-name/ji/jinja2-cli/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
index e004bd18c20c..f39323844088 100644
--- a/pkgs/by-name/ji/jinja2-cli/package.nix
+++ b/pkgs/by-name/ji/jinja2-cli/package.nix
@@ -13,26 +13,31 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "jinja2-cli";
-  version = "0.8.2";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mattrobenolt";
     repo = "jinja2-cli";
-    rev = version;
-    hash = "sha256-67gYt0nZX+VTVaoSxVXGzbRiXD7EMsVBFWC8wHo+Vw0=";
+    rev = "v${version}";
+    hash = "sha256-VEAJ/HHAtWd2QqZLm32mIf0YwQ67weum1sI47sKz3Hs=";
   };
 
-  nativeBuildInputs = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
+  build-system = [
+    python3.pkgs.uv-build
   ];
 
+  # Upstream pins uv_build version
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.0,<0.10.0" "uv_build"
+  '';
+
   nativeCheckInputs = [
     python3.pkgs.pytestCheckHook
   ];
 
-  propagatedBuildInputs =
+  dependencies =
     with python3.pkgs;
     [
       jinja2
