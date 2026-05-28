From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] python3Packages.smg-grpc-servicer: init at 0.5.3
Date: Thu, 28 May 2026 08:39:43 +0000
Message-ID: <525141.patch.d5d723a5073d@nixpkgs.nixlore.dev>
In-Reply-To: <525141@nixpkgs.nixlore.dev>
References: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141/commits/d5d723a5073dceb83d23450deab8801e93156d8a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../smg-grpc-servicer/default.nix             | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/smg-grpc-servicer/default.nix

diff --git a/pkgs/development/python-modules/smg-grpc-servicer/default.nix b/pkgs/development/python-modules/smg-grpc-servicer/default.nix
new file mode 100644
index 000000000000..9a4de462b537
--- /dev/null
+++ b/pkgs/development/python-modules/smg-grpc-servicer/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  grpcio,
+  grpcio-health-checking,
+  grpcio-reflection,
+  mlx,
+  mlx-lm,
+  setuptools,
+  smg-grpc-proto,
+  vllm,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "smg-grpc-servicer";
+  version = "0.5.3";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lightseekorg";
+    repo = "smg";
+    # https://github.com/lightseekorg/smg/actions/workflows/release-grpc.yml
+    rev = "c5d7afd94c31fa0c0ae33d464a50bff349246869";
+    hash = "sha256-MIJCnqYXI3VQrPWtwRRrgdhgzUw503E4iQjDsyDGDHc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/grpc_servicer";
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    grpcio
+    grpcio-health-checking
+    grpcio-reflection
+    smg-grpc-proto
+  ];
+
+  optional-dependencies = {
+    mlx = [
+      mlx
+      mlx-lm
+      smg-grpc-proto
+    ];
+    sglang = [
+      # sglang
+    ];
+    vllm = [
+      vllm
+    ];
+  };
+
+  pythonImportsCheck = [ "smg_grpc_servicer" ];
+
+  meta = {
+    description = "SMG gRPC servicer implementations for LLM inference engines (vLLM, SGLang, MLX)";
+    homepage = "https://github.com/lightseekorg/smg/tree/main/grpc_servicer";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1df28e938e7e..2812a2b0b102 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18190,6 +18190,8 @@ self: super: with self; {
 
   smg-grpc-proto = callPackage ../development/python-modules/smg-grpc-proto { };
 
+  smg-grpc-servicer = callPackage ../development/python-modules/smg-grpc-servicer { };
+
   smhi-pkg = callPackage ../development/python-modules/smhi-pkg { };
 
   smllib = callPackage ../development/python-modules/smllib { };
