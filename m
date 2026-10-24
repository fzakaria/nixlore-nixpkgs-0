From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.menshen-client: init at 0.2.0
Date: Sat, 24 Oct 2026 08:08:01 +0000
Message-ID: <578200.patch.f3d037d64246@nixpkgs.nixlore.dev>
In-Reply-To: <578200@nixpkgs.nixlore.dev>
References: <578200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578200/commits/f3d037d642465340808798450eefef8e4e235fa6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/menshen-client/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/menshen-client/default.nix

diff --git a/pkgs/development/python-modules/menshen-client/default.nix b/pkgs/development/python-modules/menshen-client/default.nix
new file mode 100644
index 000000000000..e197f219cd31
--- /dev/null
+++ b/pkgs/development/python-modules/menshen-client/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  requests,
+  pytestCheckHook,
+  pytest-cov,
+  pytest-responses,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "menshen-client";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    pname = "menshen_client";
+    owner = "suitenumerique";
+    repo = "menshen";
+    tag = "v${finalAttrs.version}-client";
+    hash = "sha256-Y35auBQhGS1+7Y0/IqWoE+OmbUuVffFpSUe9rT1fMCw=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src/client";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.12.17,<0.13" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+  dependencies = [ requests ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov
+    pytest-responses
+  ];
+  pythonImportsCheck = [ "menshen_client" ];
+
+  meta = {
+    description = "An API client for Menshen, the OAuth 2.0 token exchange server";
+    homepage = "https://github.com/suitenumerique/meet/";
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..e68abaada26f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10791,6 +10791,8 @@ self: super: with self; {
 
   memray = callPackage ../development/python-modules/memray { };
 
+  menshen-client = callPackage ../development/python-modules/menshen-client { };
+
   meraki = callPackage ../development/python-modules/meraki { };
 
   mercadopago = callPackage ../development/python-modules/mercadopago { };
