From: "Ian Macalinao" <github@igm.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-connect-rust: init at 0.9.0
Date: Sun, 19 Apr 2026 22:14:25 +0000
Message-ID: <511581.patch.6dae557491a7@nixpkgs.nixlore.dev>
In-Reply-To: <511581@nixpkgs.nixlore.dev>
References: <511581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511581/commits/6dae557491a76cc90842ab4aa12d8cf9bab3a3c0
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/protoc-gen-connect-rust/package.nix    | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoc-gen-connect-rust/package.nix

diff --git a/pkgs/by-name/pr/protoc-gen-connect-rust/package.nix b/pkgs/by-name/pr/protoc-gen-connect-rust/package.nix
new file mode 100644
index 000000000000..451b3c966449
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-connect-rust/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "protoc-gen-connect-rust";
+  version = "0.9.0";
+
+  src = fetchCrate {
+    pname = "connectrpc-codegen";
+    inherit (finalAttrs) version;
+    hash = "sha256-f9MW/JbPW5bbHcJ3l5J3YFiFQdnkg3N8NTpiWH8d7LU=";
+  };
+
+  cargoHash = "sha256-eyWjHSUF0ZPtU/nrRXGQSmkhLOA+yHDDKfmfeu51ZMQ=";
+
+  meta = {
+    description = "Protoc plugin for generating ConnectRPC Rust service bindings";
+    homepage = "https://github.com/connectrpc/connect-rust";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ macalinao ];
+    mainProgram = "protoc-gen-connect-rust";
+  };
+})
