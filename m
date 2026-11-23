From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] seaweedfs-volume: init at 4.55
Date: Mon, 23 Nov 2026 13:48:38 +0000
Message-ID: <592132.patch.71c90718f7e0@nixpkgs.nixlore.dev>
In-Reply-To: <592132@nixpkgs.nixlore.dev>
References: <592132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592132/commits/71c90718f7e04a45073e6e4c88a3754470ca234c
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs-volume/package.nix | 36 ++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/se/seaweedfs-volume/package.nix

diff --git a/pkgs/by-name/se/seaweedfs-volume/package.nix b/pkgs/by-name/se/seaweedfs-volume/package.nix
new file mode 100644
index 000000000000..fedc7e1d5ef3
--- /dev/null
+++ b/pkgs/by-name/se/seaweedfs-volume/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  seaweedfs,
+  pkg-config,
+  protobuf,
+  aws-lc,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  inherit (seaweedfs) version src;
+  __structuredAttrs = true;
+
+  pname = "seaweedfs-volume";
+
+  sourceRoot = "${finalAttrs.src.name}/seaweed-volume";
+
+  cargoHash = "sha256-mwuuXOlyI32OVyeWiO49LOrdlEPhVhxhYvOKZL6exDk=";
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
+  ];
+
+  meta = {
+    inherit (seaweedfs.meta) homepage license maintainers;
+
+    description = "weed-volume is a drop-in replacement for SeaweedFS's Go volume server";
+    mainProgram = "weed-volume";
+  };
+})
