From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.smg-grpc-proto: init at 0.4.8
Date: Fri, 05 Jun 2026 14:20:32 +0000
Message-ID: <528443.patch.e534847c746e@nixpkgs.nixlore.dev>
In-Reply-To: <528443@nixpkgs.nixlore.dev>
References: <528443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528443/commits/e534847c746e6bbc632d6d877518a90a13d84a2a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smg-grpc-proto/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/smg-grpc-proto/default.nix

diff --git a/pkgs/development/python-modules/smg-grpc-proto/default.nix b/pkgs/development/python-modules/smg-grpc-proto/default.nix
new file mode 100644
index 000000000000..5f25a0871d70
--- /dev/null
+++ b/pkgs/development/python-modules/smg-grpc-proto/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  grpcio-tools,
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "smg-grpc-proto";
+  version = "0.4.8";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # No tags on GitHub
+  src = fetchPypi {
+    format = "setuptools";
+    pname = "smg_grpc_proto";
+    inherit (finalAttrs) version;
+    hash = "sha256-BK2sEbhHsa5/+yej9SB5A06SHB+9oCuuMmwENHJPyHY=";
+  };
+
+  build-system = [
+    grpcio-tools
+    setuptools
+  ];
+
+  postInstall = ''
+    find $out -name __pycache__ -type d | xargs rm -rv
+  '';
+
+  env.PYTHONDONTWRITEBYTECODE = 1;
+
+  pythonImportsCheck = [ "smg_grpc_proto" ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "SMG gRPC proto definitions for SGLang, vLLM, TRT-LLM, and MLX";
+    homepage = "https://github.com/lightseekorg/smg/tree/main/crates/grpc_client/python";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9940f1ae2498..5449cdf710a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18220,6 +18220,8 @@ self: super: with self; {
 
   smdebug-rulesconfig = callPackage ../development/python-modules/smdebug-rulesconfig { };
 
+  smg-grpc-proto = callPackage ../development/python-modules/smg-grpc-proto { };
+
   smhi-pkg = callPackage ../development/python-modules/smhi-pkg { };
 
   smllib = callPackage ../development/python-modules/smllib { };
