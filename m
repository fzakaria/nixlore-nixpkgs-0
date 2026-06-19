From: "Matthew Wilding" <mbwilding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] open-ecc: init at 0.0.7
Date: Fri, 19 Jun 2026 09:03:14 +0000
Message-ID: <533232.patch.980b63da501b@nixpkgs.nixlore.dev>
In-Reply-To: <533232@nixpkgs.nixlore.dev>
References: <533232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533232/commits/980b63da501ba6fe0e04196de763631d40e6cc59
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (claude-sonnet-4.6)
---
 pkgs/by-name/op/open-ecc/package.nix | 76 ++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/op/open-ecc/package.nix

diff --git a/pkgs/by-name/op/open-ecc/package.nix b/pkgs/by-name/op/open-ecc/package.nix
new file mode 100644
index 000000000000..a91d4089e9bc
--- /dev/null
+++ b/pkgs/by-name/op/open-ecc/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  testers,
+}:
+
+let
+  version = "0.0.7";
+
+  sources = {
+    "x86_64-linux" = {
+      url = "https://github.com/mbwilding/open-ecc/releases/download/v${version}/ecc-Linux-musl-x86_64.tar.gz";
+      hash = "sha256-NaSVQ8WcbN2PEpNuaz/JEex/1T5mHgz7vQWsAdPR2gc=";
+    };
+    "aarch64-linux" = {
+      url = "https://github.com/mbwilding/open-ecc/releases/download/v${version}/ecc-Linux-musl-arm64.tar.gz";
+      hash = "sha256-cRrBWgY25owmtyCaNc8wXyhfshYhsbc8vgInuw/klJE=";
+    };
+    "x86_64-freebsd" = {
+      url = "https://github.com/mbwilding/open-ecc/releases/download/v${version}/ecc-FreeBSD-x86_64.tar.gz";
+      hash = "sha256-b0XVwZpudNBw+oOGw9HGmxHCs0Wu1gAsesiyg9U07qM=";
+    };
+    "aarch64-darwin" = {
+      url = "https://github.com/mbwilding/open-ecc/releases/download/v${version}/ecc-macOS-arm64.tar.gz";
+      hash = "sha256-sepO2Ws6qfQqEqGootKoqLF9TjB2sfDhgBaiQ6Rpcm4=";
+    };
+    "x86_64-darwin" = {
+      url = "https://github.com/mbwilding/open-ecc/releases/download/v${version}/ecc-macOS-x86_64.tar.gz";
+      hash = "sha256-I33KRaVTUKaYJG5zqjFMArLW5gqcVTOZU/QaOxJtMeA=";
+    };
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "open-ecc";
+  inherit version;
+
+  src = fetchurl {
+    inherit (source) url hash;
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = ".";
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 ecc $out/bin/ecc
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Unofficial Elgato Command Centre cross-platform CLI";
+    homepage = "https://github.com/mbwilding/open-ecc";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ mbwilding ];
+    platforms = builtins.attrNames sources;
+    mainProgram = "ecc";
+  };
+})
