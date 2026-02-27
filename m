From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtk: init at 0.22.2
Date: Fri, 27 Feb 2026 06:24:11 +0000
Message-ID: <494610.patch.9d3d4ab30122@nixpkgs.nixlore.dev>
In-Reply-To: <494610@nixpkgs.nixlore.dev>
References: <494610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494610/commits/9d3d4ab301220881b5a6385234de581044d8390b
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rtk is a high-performance CLI proxy that reduces LLM token consumption
by 60-90% on common developer commands. It works by filtering and
compressing command outputs before they reach the LLM context window.

https://github.com/rtk-ai/rtk

The upstream rusqlite dependency uses the `bundled` feature to compile
SQLite from source. This is replaced with the system sqlite library
following the same approach used by matrix-conduit.
---
 pkgs/by-name/rt/rtk/package.nix | 55 +++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/rt/rtk/package.nix

diff --git a/pkgs/by-name/rt/rtk/package.nix b/pkgs/by-name/rt/rtk/package.nix
new file mode 100644
index 000000000000..2084d973239a
--- /dev/null
+++ b/pkgs/by-name/rt/rtk/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rtk";
+  version = "0.22.2";
+
+  src = fetchFromGitHub {
+    owner = "rtk-ai";
+    repo = "rtk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dNODYk5PNiKU6+9AgB9c5f06PCcjStwFPEpuIb+BT0g=";
+  };
+
+  cargoHash = "sha256-lgmgorgT/KDSyzEcE33qkPF4f/3LJbAzEH0s9thTohE=";
+
+  preBuild = ''
+    substituteInPlace Cargo.toml --replace-fail 'features = ["bundled"]' 'features = []'
+    cargo update --offline -p rusqlite
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI proxy that reduces LLM token consumption by 60-90% on common dev commands";
+    homepage = "https://github.com/rtk-ai/rtk";
+    changelog = "https://github.com/rtk-ai/rtk/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryoppippi ];
+    mainProgram = "rtk";
+  };
+})
