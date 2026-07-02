From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.caido-schema-proxy: init at 0.57.0
Date: Thu, 02 Jul 2026 21:09:19 +0000
Message-ID: <537943.patch.4ad209cd88da@nixpkgs.nixlore.dev>
In-Reply-To: <537943@nixpkgs.nixlore.dev>
References: <537943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537943/commits/4ad209cd88da495bafe0155b68017cf00644effd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caido Proxy API schemas (GraphQL and OpenAPI)

https://pypi.org/project/caido-schema-proxy
---
 .../caido-schema-proxy/default.nix            | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/caido-schema-proxy/default.nix

diff --git a/pkgs/development/python-modules/caido-schema-proxy/default.nix b/pkgs/development/python-modules/caido-schema-proxy/default.nix
new file mode 100644
index 000000000000..5a0d647b5adf
--- /dev/null
+++ b/pkgs/development/python-modules/caido-schema-proxy/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "caido-schema-proxy";
+  version = "0.57.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "caido_schema_proxy";
+    inherit (finalAttrs) version;
+    hash = "sha256-5hholzMKrNuJZUZIvg+phProD8OZ/YB0ZSGReGa2IqU=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "caido_schema_proxy" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Caido Proxy API schemas (GraphQL and OpenAPI)";
+    homepage = "https://pypi.org/project/caido-schema-proxy";
+    license = lib.licenses.cc-by-40;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35be82f254a9..326641bcdb61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2470,6 +2470,8 @@ self: super: with self; {
     }
   );
 
+  caido-schema-proxy = callPackage ../development/python-modules/caido-schema-proxy { };
+
   caido-server-auth = callPackage ../development/python-modules/caido-server-auth { };
 
   caio = callPackage ../development/python-modules/caio { };
