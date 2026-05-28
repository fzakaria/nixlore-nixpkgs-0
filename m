From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] python3Packages.smg-grpc-proto: init at 0.4.8
Date: Thu, 28 May 2026 08:39:37 +0000
Message-ID: <525141.patch.5039b580fa83@nixpkgs.nixlore.dev>
In-Reply-To: <525141@nixpkgs.nixlore.dev>
References: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141/commits/5039b580fa833ac5ad3b1dbef6e0df647963a180
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smg-grpc-proto/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/smg-grpc-proto/default.nix

diff --git a/pkgs/development/python-modules/smg-grpc-proto/default.nix b/pkgs/development/python-modules/smg-grpc-proto/default.nix
new file mode 100644
index 000000000000..fea863b9416b
--- /dev/null
+++ b/pkgs/development/python-modules/smg-grpc-proto/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  grpcio-tools,
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "smg-grpc-proto";
+  version = "0.4.8";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lightseekorg";
+    repo = "smg";
+    # https://github.com/lightseekorg/smg/actions/workflows/release-grpc.yml
+    rev = "5c875dbc3485a720f4675c886b53cd5a95c26ccc";
+    hash = "sha256-VbjHarLWqqlbGnmK4yrlWIdA3xTbfNLPEKhOuOWXAUs=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/crates/grpc_client/python";
+
+  build-system = [
+    grpcio-tools
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "smg_grpc_proto"
+  ];
+
+  meta = {
+    description = "SMG gRPC proto definitions for SGLang, vLLM, TRT-LLM, and MLX";
+    homepage = "https://github.com/lightseekorg/smg/tree/main/crates/grpc_client/python";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76db91f5e4da..32649d0a8cf6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18186,6 +18186,8 @@ self: super: with self; {
 
   smdebug-rulesconfig = callPackage ../development/python-modules/smdebug-rulesconfig { };
 
+  smg-grpc-proto = callPackage ../development/python-modules/smg-grpc-proto { };
+
   smhi-pkg = callPackage ../development/python-modules/smhi-pkg { };
 
   smllib = callPackage ../development/python-modules/smllib { };
