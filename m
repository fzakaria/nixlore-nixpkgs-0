From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asdcontrol: init at 0.6.0
Date: Fri, 13 Nov 2026 10:57:13 +0000
Message-ID: <587607.patch.c2950509946e@nixpkgs.nixlore.dev>
In-Reply-To: <587607@nixpkgs.nixlore.dev>
References: <587607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587607/commits/c2950509946ec8fa9b297e664cb90fb16bfde524
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apple Studio Display and Pro Display XDR brightness control CLI.

Assisted-by: Gemini CLI (gemini-3.8-flash)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/as/asdcontrol/package.nix | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/as/asdcontrol/package.nix

diff --git a/pkgs/by-name/as/asdcontrol/package.nix b/pkgs/by-name/as/asdcontrol/package.nix
new file mode 100644
index 000000000000..3c4d0da8b4a9
--- /dev/null
+++ b/pkgs/by-name/as/asdcontrol/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "asdcontrol";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "omakasui";
+    repo = "asdcontrol";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kxzkZeoUZu3dUp/E95h5e8R/BMLakyIgoSug2j0jOR4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  makeFlags = [ "asdcontrol" ];
+
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 asdcontrol $out/bin/asdcontrol
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--help";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Apple Studio Display and Pro Display XDR brightness control for Linux";
+    homepage = "https://github.com/omakasui/asdcontrol";
+    changelog = "https://github.com/omakasui/asdcontrol/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.linux;
+    mainProgram = "asdcontrol";
+  };
+})
