From: "J.P. Zivalich" <j.p.zivalich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipekit: init at 6.65.5
Date: Wed, 20 May 2026 08:09:54 +0000
Message-ID: <522171.patch.dde9088ecd10@nixpkgs.nixlore.dev>
In-Reply-To: <522171@nixpkgs.nixlore.dev>
References: <522171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522171/commits/dde9088ecd1092ef63e45f880165a428c761ffe3
X-GitHub-Login: JPZ13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pipekit CLI distributed as prebuilt tarballs from
https://github.com/pipekit/cli/releases. Proprietary binary; marked
unfree with sourceProvenance = [ binaryNativeCode ] following the
pattern used by slack, zoom-us, _1password-cli, and snyk.

Supports x86_64-linux, aarch64-linux, x86_64-darwin, and aarch64-darwin.
passthru.updateScript = nix-update-script { } so subsequent version
bumps can be driven by nix-update.

Assisted-by: Claude Code (Anthropic Claude Opus 4.7)

Signed-off-by: J.P. Zivalich <j.p.zivalich@gmail.com>

pipekit: init at 6.65.5

Pipekit CLI distributed as prebuilt tarballs from
https://github.com/pipekit/cli/releases. Proprietary binary; marked
unfree with sourceProvenance = [ binaryNativeCode ] following the
pattern used by slack, zoom-us, _1password-cli, and snyk.

Supports x86_64-linux and aarch64-linux. passthru.updateScript =
nix-update-script { } so subsequent version bumps can be driven by
nix-update.

Assisted-by: Claude Code (Anthropic Claude Opus 4.7)

Signed-off-by: J.P. Zivalich <j.p.zivalich@gmail.com>
---
 pkgs/by-name/pi/pipekit/package.nix | 62 +++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/pi/pipekit/package.nix

diff --git a/pkgs/by-name/pi/pipekit/package.nix b/pkgs/by-name/pi/pipekit/package.nix
new file mode 100644
index 000000000000..e8ed65f77828
--- /dev/null
+++ b/pkgs/by-name/pi/pipekit/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+let
+  sources = {
+    "x86_64-linux" = {
+      suffix = "linux_amd64";
+      hash = "sha256-3TTVSCZcsUVfNzC9hWn0OLytMAOxL39f5IlqCReCw7g=";
+    };
+    "aarch64-linux" = {
+      suffix = "linux_arm64";
+      hash = "sha256-pHygFgvMdyh8NQeGwZ1iNkaU1q+pcxvn5/CaoO/amIc=";
+    };
+  };
+  inherit (stdenvNoCC.hostPlatform) system;
+  source = sources.${system} or (throw "pipekit: no prebuilt binary for ${system}");
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pipekit";
+  version = "6.65.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/pipekit/cli/releases/download/v${finalAttrs.version}/cli_${finalAttrs.version}_${source.suffix}.tar.gz";
+    inherit (source) hash;
+  };
+
+  sourceRoot = ".";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 pipekit -t $out/bin
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for Pipekit. Observability, governance, and scale for Argo Workflows";
+    homepage = "https://pipekit.io";
+    changelog = "https://github.com/pipekit/cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.unfree;
+    mainProgram = "pipekit";
+    maintainers = with lib.maintainers; [ jpz13 ];
+    platforms = builtins.attrNames sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
