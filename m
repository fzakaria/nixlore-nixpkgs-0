From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antigravity-acp: init at 1.0.0
Date: Sun, 30 Aug 2026 08:10:34 +0000
Message-ID: <557926.patch.0cded46f11b3@nixpkgs.nixlore.dev>
In-Reply-To: <557926@nixpkgs.nixlore.dev>
References: <557926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557926/commits/0cded46f11b3cf1e11c01d04cf66dac362cdaf94
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-acp/package.nix | 76 +++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/an/antigravity-acp/package.nix

diff --git a/pkgs/by-name/an/antigravity-acp/package.nix b/pkgs/by-name/an/antigravity-acp/package.nix
new file mode 100644
index 000000000000..2b8111f375d7
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-acp/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  autoPatchelfHook,
+}:
+let
+  sources = {
+    x86_64-linux = {
+      url = "https://dl.google.com/agy-extensions/releases/linux/agy-acp-server-agy_acp_server_20260818_01_RC01-linux-x86_64.zip";
+      hash = "sha256-zj8JYoV1slSXz1o8GdBztJrLgPHasf+FkpGenJuHmeE="; # Run `nix store prefetch-file <url>`
+    };
+    aarch64-linux = {
+      url = "https://dl.google.com/agy-extensions/releases/linux/agy-acp-server-agy_acp_server_20260818_01_RC01-linux-arm64.zip";
+      hash = "sha256-cPzaxwaE3mD3oOsW6kl9bMRJhyhCDwYOCFDPyakym0A=";
+    };
+    aarch64-darwin = {
+      url = "https://dl.google.com/agy-extensions/releases/macos/agy-acp-server-agy_acp_server_20260818_01_RC01-darwin-arm64.zip";
+      hash = "sha256-8SLKfnAwon+WSdpM8afYDhLEjF9hGP81r/w01Wy/g90=";
+    };
+  };
+
+  srcInfo =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported platform for antigravity-acp: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation {
+  pname = "antigravity-acp";
+  version = "1.0.0";
+
+  src = fetchurl {
+    inherit (srcInfo) url hash;
+  };
+
+  nativeBuildInputs = [
+    unzip
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = ".";
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -m755 agy_acp_server.par $out/bin/agy_acp_server.par
+    install -m555 localharness_external $out/bin/localharness_external
+
+    ln -s $out/bin/agy_acp_server.par $out/bin/agy_acp_server
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Google's AI coding agent. Official ACP server powered by Antigravity";
+    homepage = "https://antigravity.google/docs/ide/extensions";
+    license = lib.licenses.unfree;
+    maintainers = [
+      lib.maintainers.aliheidary1381
+      lib.maintainers.johnrtitor
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = "agy_acp_server";
+  };
+}
