From: "Wesley" <25974464+wslyvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperweight: init at 1.2.1
Date: Wed, 09 Dec 2026 20:57:34 +0000
Message-ID: <600016.patch.f1ed468f37c4@nixpkgs.nixlore.dev>
In-Reply-To: <600016@nixpkgs.nixlore.dev>
References: <600016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600016/commits/f1ed468f37c487fa28d28c5d5c427a5b0b676aee
X-GitHub-Login: wslyvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/pa/paperweight/package.nix | 65 +++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/pa/paperweight/package.nix

diff --git a/pkgs/by-name/pa/paperweight/package.nix b/pkgs/by-name/pa/paperweight/package.nix
new file mode 100644
index 000000000000..52aff7c0ce62
--- /dev/null
+++ b/pkgs/by-name/pa/paperweight/package.nix
@@ -0,0 +1,65 @@
+{
+  appimageTools,
+  buildFHSEnv,
+  fetchurl,
+  lib,
+  nix-update-script,
+  writeShellScript,
+}:
+
+let
+  # The MCP client starts the bundled launcher outside the desktop wrapper.
+  mcpRuntime = buildFHSEnv (
+    appimageTools.defaultFhsEnvArgs
+    // {
+      name = "paperweight-mcp-runtime";
+      runScript = writeShellScript "paperweight-mcp-run" ''
+        exec "$@"
+      '';
+    }
+  );
+in
+appimageTools.wrapAppImage (finalAttrs: {
+  pname = "paperweight";
+  version = "1.2.1";
+
+  src = fetchurl {
+    url = "https://github.com/wslyvh/paperweight/releases/download/v${finalAttrs.version}/Paperweight-${finalAttrs.version}.AppImage";
+    hash = "sha256-/3cvSPvW8jznNx3rLiBK6ARA0rc28p5AMn31fFMIibA=";
+  };
+
+  contents = appimageTools.extract {
+    inherit (finalAttrs) pname version src;
+    postExtract = ''
+      launcher="$out/resources/paperweight-mcp"
+      chmod u+w "$launcher"
+      substituteInPlace "$launcher" \
+        --replace-fail 'exec "$PAPERWEIGHT_EXECUTABLE" "$@"' \
+        'exec ${mcpRuntime}/bin/paperweight-mcp-runtime "$PAPERWEIGHT_EXECUTABLE" "$@"'
+    '';
+  };
+
+  extraInstallCommands = ''
+    install -Dm444 "${finalAttrs.contents}/email.paperweight.desktop" \
+      "$out/share/applications/email.paperweight.desktop"
+    substituteInPlace "$out/share/applications/email.paperweight.desktop" \
+      --replace-fail 'Exec=AppRun %U' 'Exec=paperweight %U'
+    install -Dm444 "${finalAttrs.contents}/usr/share/icons/hicolor/512x512/apps/paperweight.png" \
+      "$out/share/icons/hicolor/512x512/apps/paperweight.png"
+  '';
+
+  passthru = {
+    inherit (finalAttrs) contents src;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Scans your inbox to map your digital footprint";
+    homepage = "https://www.paperweight.email/";
+    license = lib.licenses.mit;
+    mainProgram = "paperweight";
+    maintainers = [ lib.maintainers.wslyvh ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
