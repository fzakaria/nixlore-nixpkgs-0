From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perry: init at 0.5.345
Date: Wed, 29 Apr 2026 03:44:03 +0000
Message-ID: <514630.patch.0d3b194c5a8f@nixpkgs.nixlore.dev>
In-Reply-To: <514630@nixpkgs.nixlore.dev>
References: <514630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514630/commits/0d3b194c5a8fd3e4fc9b49c8bde9c99609990537
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perry/package.nix | 79 +++++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/pe/perry/package.nix

diff --git a/pkgs/by-name/pe/perry/package.nix b/pkgs/by-name/pe/perry/package.nix
new file mode 100644
index 000000000000..9a7045443fb6
--- /dev/null
+++ b/pkgs/by-name/pe/perry/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  stdenvNoCC,
+  deno,
+  gtk4,
+  makeBinaryWrapper,
+  clang,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "perry";
+  version = "0.5.345";
+
+  src = fetchFromGitHub {
+    owner = "PerryTS";
+    repo = "perry";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mgqk/savFP8FB3SN4IPqCV1bljJXT2gXDUAV01C4Tw8=";
+  };
+
+  cargoHash = "sha256-eE0f2P0ldSIeuJ0OzrtCbaRHNsg/g8ENT2TMbGWFLRw=";
+
+  cargoTestFlags = [
+    "--workspace"
+    "--exclude"
+    "perry-ui-ios"
+    "--exclude"
+    "perry-ui-visionos"
+    "--exclude"
+    "perry-ui-tvos"
+    "--exclude"
+    "perry-ui-watchos"
+    "--exclude"
+    "perry-ui-gtk4"
+    "--exclude"
+    "perry-ui-android"
+    "--exclude"
+    "perry-ui-windows"
+  ];
+
+  env.RUSTY_V8_ARCHIVE = deno.librusty_v8;
+
+  buildInputs = lib.optionals stdenvNoCC.isLinux [ gtk4 ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
+      --prefix PATH : ${lib.makeBinPath [ clang ]} \
+      --prefix LD_LIBRARY_PATH : $out/lib
+    rm -f $out/bin/styling-matrix
+  '';
+
+  __structuredAttrs = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Native TypeScript compiler written in Rust";
+    homepage = "https://www.perryts.com";
+    downloadPage = "https://github.com/PerryTS/perry/releases";
+    changelog = "https://github.com/PerryTS/perry/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chillcicada ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode # librusty_v8.a
+    ];
+    mainProgram = "perry";
+    hydraPlatforms = lib.lists.remove "x86_64-darwin" lib.platforms.all;
+  };
+})
