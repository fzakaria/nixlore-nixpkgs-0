From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-lint: 25.8.2 -> 26.11.0
Date: Thu, 19 Nov 2026 18:17:02 +0000
Message-ID: <590546.patch.939f656c8622@nixpkgs.nixlore.dev>
In-Reply-To: <590546@nixpkgs.nixlore.dev>
References: <590546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590546/commits/939f656c86227a2f931b67fe3b27f8aa4da017bb
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ansible/ansible-lint/releases/tag/v26.11.0

Sync dependencies with upstream's pyproject.toml: rich and
importlib-metadata are no longer required, while cffi, cryptography,
distro, pathspec and referencing are. The ruamel.yaml version is no
longer capped upstream, so pythonRelaxDeps is dropped.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/an/ansible-lint/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/an/ansible-lint/package.nix b/pkgs/by-name/an/ansible-lint/package.nix
index 5e0ab55cf533..dc689a23a873 100644
--- a/pkgs/by-name/an/ansible-lint/package.nix
+++ b/pkgs/by-name/an/ansible-lint/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ansible-lint";
-  version = "25.8.2";
+  version = "26.11.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "ansible_lint";
-    hash = "sha256-Nd093RLYBjh2kVvy8GuaG4D9J6fLHKTOUcjOu4RpCSI=";
+    hash = "sha256-dIEyA6pUUNcgw9hrnQ1N3FHTDjasaeHw2fdlD1o7XdM=";
   };
 
   postPatch = ''
@@ -29,24 +29,25 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = with python3Packages; [
-    # https://github.com/ansible/ansible-lint/blob/master/.config/requirements.in
+    # https://github.com/ansible/ansible-lint/blob/main/pyproject.toml
     ansible-core
     ansible-compat
     black
+    cffi
+    cryptography
+    distro
     filelock
-    importlib-metadata
     jsonschema
     packaging
+    pathspec
     pyyaml
-    rich
+    referencing
     ruamel-yaml
     subprocess-tee
     wcmatch
     yamllint
   ];
 
-  pythonRelaxDeps = [ "ruamel.yaml" ];
-
   # tests can't be easily run without installing things from ansible-galaxy
   doCheck = false;
 
