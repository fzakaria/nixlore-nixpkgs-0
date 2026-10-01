From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python3Packages.litellm-proxy-extras: init at 0.4.108
Date: Thu, 01 Oct 2026 00:47:55 +0000
Message-ID: <568832.patch.de29cf83f8f5@nixpkgs.nixlore.dev>
In-Reply-To: <568832@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832/commits/de29cf83f8f59d0788115628c2b27c54016f1741
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../litellm-proxy-extras/default.nix          | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/litellm-proxy-extras/default.nix

diff --git a/pkgs/development/python-modules/litellm-proxy-extras/default.nix b/pkgs/development/python-modules/litellm-proxy-extras/default.nix
new file mode 100644
index 000000000000..e8a09c06c6af
--- /dev/null
+++ b/pkgs/development/python-modules/litellm-proxy-extras/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  litellm,
+  uv-build,
+  psycopg,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "litellm-proxy-extras";
+  version = "0.4.108";
+  pyproject = true;
+
+  inherit (litellm) src;
+
+  sourceRoot = "${finalAttrs.src.name}/litellm-proxy-extras";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build==0.11.8" "uv_build"
+
+    # prebuilt wheels committed upstream
+    rm -r dist
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [ psycopg ];
+
+  pythonRemoveDeps = [ "psycopg-binary" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "litellm_proxy_extras" ];
+
+  meta = {
+    description = "Database migrations and Prisma tooling for the LiteLLM proxy";
+    homepage = "https://github.com/BerriAI/litellm/tree/main/litellm-proxy-extras";
+    license = lib.licenses.mit;
+    inherit (litellm.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3840d2f05230..243683c27faf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10034,6 +10034,8 @@ self: super: with self; {
 
   litellm = callPackage ../development/python-modules/litellm { };
 
+  litellm-proxy-extras = callPackage ../development/python-modules/litellm-proxy-extras { };
+
   litemapy = callPackage ../development/python-modules/litemapy { };
 
   litestar = callPackage ../development/python-modules/litestar { };
