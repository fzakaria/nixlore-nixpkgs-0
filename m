From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] teos-watchtower-plugin: migrate to by-name
Date: Sun, 07 Jun 2026 23:08:16 +0000
Message-ID: <529310.patch.c36f8391520c@nixpkgs.nixlore.dev>
In-Reply-To: <529310@nixpkgs.nixlore.dev>
References: <529310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529310/commits/c36f8391520ca4550e2da54d89e8f4a883497512
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/blockchains/teos/default.nix | 28 ---------------
 .../te/teos-watchtower-plugin/package.nix     | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 35 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/te/teos-watchtower-plugin/package.nix

diff --git a/pkgs/applications/blockchains/teos/default.nix b/pkgs/applications/blockchains/teos/default.nix
index 4d687602ab13..fefef995a6ce 100644
--- a/pkgs/applications/blockchains/teos/default.nix
+++ b/pkgs/applications/blockchains/teos/default.nix
@@ -47,32 +47,4 @@ in
       description = "Lightning watchtower compliant with BOLT13, written in Rust";
     };
   };
-
-  teos-watchtower-plugin = rustPlatform.buildRustPackage {
-    pname = "teos-watchtower-plugin";
-    inherit version src;
-
-    cargoHash = "sha256-lod5I94T4wGwXEDtvh2AyaDYM0byCfaSBP8emKV7+3M=";
-
-    buildAndTestSubdir = "watchtower-plugin";
-
-    nativeBuildInputs = [
-      pkg-config
-      protobuf
-      rustfmt
-    ];
-
-    buildInputs = [
-      openssl
-    ];
-
-    passthru.updateScript = updateScript;
-
-    __darwinAllowLocalNetworking = true;
-
-    meta = meta // {
-      description = "Lightning watchtower plugin for clightning";
-      mainProgram = "watchtower-client";
-    };
-  };
 }
diff --git a/pkgs/by-name/te/teos-watchtower-plugin/package.nix b/pkgs/by-name/te/teos-watchtower-plugin/package.nix
new file mode 100644
index 000000000000..3da03f5357b4
--- /dev/null
+++ b/pkgs/by-name/te/teos-watchtower-plugin/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  teos,
+  pkg-config,
+  protobuf,
+  rustfmt,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "teos-watchtower-plugin";
+  inherit (teos) version src;
+
+  cargoHash = "sha256-lod5I94T4wGwXEDtvh2AyaDYM0byCfaSBP8emKV7+3M=";
+
+  buildAndTestSubdir = "watchtower-plugin";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+    rustfmt
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = teos.meta // {
+    description = "Lightning watchtower plugin for clightning";
+    mainProgram = "watchtower-client";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd8f9f157605..fdc3d31f9367 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10236,7 +10236,6 @@ with pkgs;
 
   inherit (callPackages ../applications/blockchains/teos { })
     teos
-    teos-watchtower-plugin
     ;
 
   vertcoind = vertcoin.override {
