From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: fix riscv64-linux & loongarch64 build
Date: Wed, 14 Oct 2026 10:10:35 +0000
Message-ID: <573960.patch.6d9a1dc4e21d@nixpkgs.nixlore.dev>
In-Reply-To: <573960@nixpkgs.nixlore.dev>
References: <573960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573960/commits/6d9a1dc4e21d3237436ddb0a26c68770f6b6b46f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/package.nix | 57 ++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index c8ff9206ab9f..7c03f72e20cd 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -9,6 +9,9 @@
   pnpm_11,
   fetchPnpmDeps,
   fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  lightningcss,
   nixosTests,
   enableAWS ? true,
   enableAzure ? true,
@@ -49,6 +52,49 @@ let
     hash = "sha256-vkFloS1cfC3EtqT0Ta0C5SeOqcNxRyYDKtjLPU3YPT8=";
   };
 
+  # rolldown and lightningcss do not publish riscv64-linux & loongarch64-linux bindings on npm.
+  needsSourceBindings = stdenv.hostPlatform.isRiscV64 || stdenv.hostPlatform.isLoongArch64;
+  bindingSuffix =
+    with stdenv.hostPlatform;
+    "${node.platform}-${node.arch}-${if isMusl then "musl" else "gnu"}";
+  rolldown-binding = rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "rolldown-binding";
+    version = "1.2.12";
+
+    src = fetchFromGitHub {
+      owner = "rolldown";
+      repo = "rolldown";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-UBQa/NA5oyqb0H6QbykmrVtf8fgS7qfZ4kof9vUs1hU=";
+    };
+
+    cargoHash = "sha256-eEm+4Q4hmSV3QN0kDYD4Zpph2x65l1hnXhuqff0zEeM=";
+
+    nativeBuildInputs = [ cmake ];
+    dontUseCmakeConfigure = true;
+
+    cargoBuildFlags = [ "--package=rolldown_binding" ];
+    doCheck = false;
+
+    installPhase = ''
+      runHook preInstall
+      install -Dm444 target/*/release/librolldown_binding.so $out/lib/rolldown-binding.node
+      runHook postInstall
+    '';
+  });
+
+  lightningcss-node = lightningcss.overrideAttrs {
+    pname = "lightningcss-node";
+    cargoBuildFeatures = [ ];
+    cargoBuildFlags = [ "--package=lightningcss_node" ];
+    doCheck = false;
+    installPhase = ''
+      runHook preInstall
+      install -Dm444 target/*/release/liblightningcss_node.so $out/lib/lightningcss.node
+      runHook postInstall
+    '';
+  };
+
   assets = stdenv.mkDerivation (finalAssetsAttrs: {
     pname = "${pname}-assets";
     inherit version;
@@ -87,6 +133,17 @@ let
       runHook postCheck
     '';
 
+    preBuild =
+      if needsSourceBindings then
+        ''
+          cp ${rolldown-binding}/lib/rolldown-binding.node \
+            node_modules/.pnpm/rolldown@${rolldown-binding.version}/node_modules/rolldown/dist/shared/rolldown-binding.${bindingSuffix}.node
+          cp ${lightningcss-node}/lib/lightningcss.node \
+            node_modules/.pnpm/lightningcss@${lightningcss.version}/node_modules/lightningcss/lightningcss.${bindingSuffix}.node
+        ''
+      else
+        null;
+
     buildPhase = ''
       runHook preBuild
 
