From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rea: init at 6.8.0
Date: Thu, 05 Nov 2026 18:20:51 +0000
Message-ID: <583714.patch.e587a5b100f9@nixpkgs.nixlore.dev>
In-Reply-To: <583714@nixpkgs.nixlore.dev>
References: <583714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583714/commits/e587a5b100f973a109210fb7cfebd3f6055fd8f0
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

REA: Reverse Engineer Anything: https://github.com/morluto/rea
One MCP for reverse engineering across binaries, applications, and runtime behavior.

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/re/rea/package.nix | 60 +++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/re/rea/package.nix

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
new file mode 100644
index 000000000000..f67f251a195a
--- /dev/null
+++ b/pkgs/by-name/re/rea/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs,
+  versionCheckHook,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "rea";
+  version = "6.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "morluto";
+    repo = "rea";
+    tag = "rea-agents-${finalAttrs.version}";
+    hash = "sha256-2ADn3U3lvUoB4tCEpzO0rMfYE4sis+5uBiEazcp0gpI=";
+  };
+
+  npmDepsHash = "sha256-3WPXD+qm5WVfrTEvepKwX5RZBfbLBcPB0uDmKIx4MR8=";
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail '"node": "^22.23.4 || ^24.22.1 || >=26.12.1"' '"node": "^22.23.4 || ^24.21.0 || >=26.12.1"' \
+      --replace-fail '"prepack": "node scripts/prepack.mjs"' '"prepack": "true"' \
+      --replace-fail '"prepare": "node scripts/prepare.mjs"' '"prepare": "true"'
+
+    substituteInPlace src/domain/runtimeVersion.ts \
+      --replace-fail '"^22.23.4 || ^24.22.1 || >=26.12.1"' '"^22.23.4 || ^24.21.0 || >=26.12.1"'
+
+    substituteInPlace scripts/run-typescript.mjs \
+      --replace-fail '? "tsrs"' '? "typescript"'
+  '';
+
+  npmBuildScript = "compile";
+
+  postBuild = ''
+    npm run artifacts:skills
+  '';
+
+  npmPackFlags = [ "--ignore-scripts" ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Reverse engineer anything from the terminal or agent with one CLI and MCP server";
+    homepage = "https://github.com/morluto/rea";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ johnrtitor ];
+    mainProgram = "rea";
+  };
+})
