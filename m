From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] seaweedfs-worker: init at 4.55
Date: Mon, 23 Nov 2026 13:48:39 +0000
Message-ID: <592132.patch.e6f23c92df3a@nixpkgs.nixlore.dev>
In-Reply-To: <592132@nixpkgs.nixlore.dev>
References: <592132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592132/commits/e6f23c92df3a3ba780c1db03ff0bd2a3f8f1fa98
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs-worker/package.nix | 38 ++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/se/seaweedfs-worker/package.nix

diff --git a/pkgs/by-name/se/seaweedfs-worker/package.nix b/pkgs/by-name/se/seaweedfs-worker/package.nix
new file mode 100644
index 000000000000..5c2d383730cf
--- /dev/null
+++ b/pkgs/by-name/se/seaweedfs-worker/package.nix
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
+  pname = "seaweedfs-worker";
+
+  sourceRoot = "${finalAttrs.src.name}/seaweed-worker";
+
+  cargoHash = "sha256-tVmJYbUYv2ivVWPgGMgwgaOSaY0ZqGZvoJZfMUHker8=";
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
+    description = "Lance maintenance job worker of Seaweedfs";
+    mainProgram = "weed-worker";
+  };
+})
