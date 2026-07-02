From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.caido-server-auth: init at 0.1.2
Date: Thu, 02 Jul 2026 21:09:18 +0000
Message-ID: <537943.patch.35ab3d593f1d@nixpkgs.nixlore.dev>
In-Reply-To: <537943@nixpkgs.nixlore.dev>
References: <537943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537943/commits/35ab3d593f1d82100734d52f5241b5408da73e36
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Authenticate with a Caido instance

https://github.com/caido-community/sdk-py/tree/main/packages/caido-server-auth
---
 .../caido-server-auth/default.nix             | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/caido-server-auth/default.nix

diff --git a/pkgs/development/python-modules/caido-server-auth/default.nix b/pkgs/development/python-modules/caido-server-auth/default.nix
new file mode 100644
index 000000000000..3cfd2424a23c
--- /dev/null
+++ b/pkgs/development/python-modules/caido-server-auth/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  gql,
+  nix-update-script,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "caido-server-auth";
+  version = "0.1.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "caido_server_auth";
+    inherit (finalAttrs) version;
+    hash = "sha256-6ywl6d4VBidgtoES9djprWPusTIlGLkMGgEZppp1JKQ=";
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
+    gql
+  ]
+  ++ gql.optional-dependencies.aiohttp
+  ++ gql.optional-dependencies.websockets;
+
+  pythonImportsCheck = [ "caido_server_auth" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Authenticate with a Caido instance";
+    homepage = "https://github.com/caido-community/sdk-py/tree/main/packages/caido-server-auth";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3cb3778fdd7..35be82f254a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2470,6 +2470,8 @@ self: super: with self; {
     }
   );
 
+  caido-server-auth = callPackage ../development/python-modules/caido-server-auth { };
+
   caio = callPackage ../development/python-modules/caio { };
 
   cairocffi = callPackage ../development/python-modules/cairocffi { };
