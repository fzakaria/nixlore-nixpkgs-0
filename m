From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] seaweedfs-vector: init at 4.55
Date: Mon, 23 Nov 2026 13:48:40 +0000
Message-ID: <592132.patch.81df121b9019@nixpkgs.nixlore.dev>
In-Reply-To: <592132@nixpkgs.nixlore.dev>
References: <592132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592132/commits/81df121b90198c3b983fdaebb6772ba8f9e9d936
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs-vector/package.nix | 38 ++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/se/seaweedfs-vector/package.nix

diff --git a/pkgs/by-name/se/seaweedfs-vector/package.nix b/pkgs/by-name/se/seaweedfs-vector/package.nix
new file mode 100644
index 000000000000..0d78aa648624
--- /dev/null
+++ b/pkgs/by-name/se/seaweedfs-vector/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  seaweedfs,
+  pkg-config,
+  protobuf,
+  aws-lc,
+  zstd,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  inherit (seaweedfs) version src;
+  __structuredAttrs = true;
+
+  pname = "seaweedfs-vector";
+
+  sourceRoot = "${finalAttrs.src.name}/seaweed-vector";
+
+  cargoHash = "sha256-tskJ74uWGm9lQb0tRxnudrA4qhKR2LpDMnSR16bD9bA=";
+
+  env.PROTOC = lib.getExe protobuf;
+
+  nativeBuildInputs = [
+    protobuf
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
+
+  meta = {
+    inherit (seaweedfs.meta) homepage license maintainers;
+
+    description = "SeaweedFS vector engine serves the S3 Vector data plane through the S3 gateway";
+    mainProgram = "weed-vector";
+  };
+})
