From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.caido-sdk-client: init at 0.2.0
Date: Thu, 02 Jul 2026 21:09:20 +0000
Message-ID: <537943.patch.e37995605dae@nixpkgs.nixlore.dev>
In-Reply-To: <537943@nixpkgs.nixlore.dev>
References: <537943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537943/commits/e37995605daecf2f5c321c00c71bcc965387ed79
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Client SDK for interacting with a Caido instance

https://pypi.org/project/caido-sdk-client
---
 .../caido-sdk-client/default.nix              | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/caido-sdk-client/default.nix

diff --git a/pkgs/development/python-modules/caido-sdk-client/default.nix b/pkgs/development/python-modules/caido-sdk-client/default.nix
new file mode 100644
index 000000000000..0abfd8b5cd62
--- /dev/null
+++ b/pkgs/development/python-modules/caido-sdk-client/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  caido-server-auth,
+  fetchPypi,
+  gql,
+  nix-update-script,
+  pydantic,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "caido-sdk-client";
+  version = "0.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "caido_sdk_client";
+    inherit (finalAttrs) version;
+    hash = "sha256-OZiP4Hs/qcaa29SWYttmDXcH1g2SRRCbFiPe+Xs5usg=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.8,<0.10.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    caido-server-auth
+    gql
+    pydantic
+  ]
+  ++ gql.optional-dependencies.aiohttp
+  ++ gql.optional-dependencies.websockets;
+
+  pythonImportsCheck = [ "caido_sdk_client" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Client SDK for interacting with a Caido instance";
+    homepage = "https://pypi.org/project/caido-sdk-client";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 326641bcdb61..86c4e4c80d37 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2472,6 +2472,8 @@ self: super: with self; {
 
   caido-schema-proxy = callPackage ../development/python-modules/caido-schema-proxy { };
 
+  caido-sdk-client = callPackage ../development/python-modules/caido-sdk-client { };
+
   caido-server-auth = callPackage ../development/python-modules/caido-server-auth { };
 
   caio = callPackage ../development/python-modules/caio { };
