From: "Matthew Wilding" <mbwilding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] steam-achievement-manager: init at 2.0.3
Date: Fri, 19 Jun 2026 09:03:16 +0000
Message-ID: <533232.patch.cdce30aeb81c@nixpkgs.nixlore.dev>
In-Reply-To: <533232@nixpkgs.nixlore.dev>
References: <533232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533232/commits/cdce30aeb81c4eaa97f59675645e63b8a3b57982
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (claude-sonnet-4.6)
---
 .../st/steam-achievement-manager/package.nix  | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/st/steam-achievement-manager/package.nix

diff --git a/pkgs/by-name/st/steam-achievement-manager/package.nix b/pkgs/by-name/st/steam-achievement-manager/package.nix
new file mode 100644
index 000000000000..0a7a4a4954d9
--- /dev/null
+++ b/pkgs/by-name/st/steam-achievement-manager/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  gcc,
+  testers,
+}:
+
+let
+  version = "2.0.3";
+
+  sources = {
+    "x86_64-linux" = {
+      url = "https://github.com/mbwilding/steam-achievement-manager/releases/download/v${version}/sam-linux-x64.zip";
+      hash = "sha256-9550vfHLrsPRKCRHOdnl3+AtjDVAMMUxWrcT/6f6vyk=";
+    };
+    "aarch64-darwin" = {
+      url = "https://github.com/mbwilding/steam-achievement-manager/releases/download/v${version}/sam-mac-arm64.zip";
+      hash = "sha256-mBGib35CqQB0EiCU2pK8rSGHEpoXTHQCWj5uQ4eSaUo=";
+    };
+    "x86_64-darwin" = {
+      url = "https://github.com/mbwilding/steam-achievement-manager/releases/download/v${version}/sam-mac-x64.zip";
+      hash = "sha256-styxsf4GJWRSkLGkud2hvz0UX81A/IA05v+3GJo9iDo=";
+    };
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "steam-achievement-manager";
+  inherit version;
+
+  src = fetchzip {
+    inherit (source) url hash;
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ gcc.cc.lib ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 sam $out/bin/sam
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 libsteam_api.so $out/lib/libsteam_api.so
+    ''}
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install -Dm644 libsteam_api.dylib $out/lib/libsteam_api.dylib
+    ''}
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Steam Achievement Manager CLI";
+    homepage = "https://github.com/mbwilding/steam-achievement-manager";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ mbwilding ];
+    platforms = builtins.attrNames sources;
+    mainProgram = "sam";
+  };
+})
