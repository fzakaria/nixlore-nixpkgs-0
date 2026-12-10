From: "Juan Herruzo" <juan@herruzo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.litellm-proxy-extras: 0.4.110 -> 0.4.123
Date: Thu, 10 Dec 2026 14:22:53 +0000
Message-ID: <600360.patch.05f2a2a80372@nixpkgs.nixlore.dev>
In-Reply-To: <600360@nixpkgs.nixlore.dev>
References: <600360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600360/commits/05f2a2a80372c4bb2d8741f715d4f86002c7f3c3
X-GitHub-Login: herruzo99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by litellm 1.113.0's proxy extra. Upstream also moved the package from
litellm-proxy-extras/ to litellm/proxy-extras/, and its tests import the
surrounding litellm package, which is not an input of this derivation.

Assisted-by: pi 1.7.0 (deepseek-v4.1-flash, opencode-go)
---
 .../python-modules/litellm-proxy-extras/default.nix      | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/litellm-proxy-extras/default.nix b/pkgs/development/python-modules/litellm-proxy-extras/default.nix
index c7f5310fa34c..3fca77aa9d47 100644
--- a/pkgs/development/python-modules/litellm-proxy-extras/default.nix
+++ b/pkgs/development/python-modules/litellm-proxy-extras/default.nix
@@ -4,17 +4,16 @@
   litellm,
   uv-build,
   psycopg,
-  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "litellm-proxy-extras";
-  version = "0.4.110";
+  version = "0.4.123";
   pyproject = true;
 
   inherit (litellm) src;
 
-  sourceRoot = "${finalAttrs.src.name}/litellm-proxy-extras";
+  sourceRoot = "${finalAttrs.src.name}/litellm/proxy-extras";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
@@ -30,7 +29,9 @@ buildPythonPackage (finalAttrs: {
 
   pythonRemoveDeps = [ "psycopg-binary" ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  # the tests import the surrounding litellm package, which is not part of this
+  # derivation's inputs; they are not runnable here
+  doCheck = false;
 
   pythonImportsCheck = [ "litellm_proxy_extras" ];
 
