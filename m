From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] konsole-theme-nu: init at 0.1.0
Date: Mon, 28 Jul 2025 13:46:30 +0000
Message-ID: <429095.patch.637cc4f694b5@nixpkgs.nixlore.dev>
In-Reply-To: <429095@nixpkgs.nixlore.dev>
References: <429095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429095/commits/637cc4f694b590d4c794b8560830c12717bba361
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A nushell package for switching Konsole color profiles programmatically.

Features:
- Switch Konsole profiles for all running instances
- List available profiles
- Get current profile
- Multi-window support
- Error handling and user feedback

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 pkgs/by-name/ko/konsole-theme-nu/package.nix | 68 ++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ko/konsole-theme-nu/package.nix

diff --git a/pkgs/by-name/ko/konsole-theme-nu/package.nix b/pkgs/by-name/ko/konsole-theme-nu/package.nix
new file mode 100644
index 000000000000..7169d322204f
--- /dev/null
+++ b/pkgs/by-name/ko/konsole-theme-nu/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nushell,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "konsole-theme-nu";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "wvhulle";
+    repo = "konsole-theme-nu";
+    rev = "c58af51efca5fc0c39ae53bc6bd202a0813175cb";
+    hash = "sha256-71FEdtavLny5o5YIF0d47U8ovdal8L3TK+XSfdORWj0=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  propagatedBuildInputs = [ nushell ];
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # Install the nushell module
+    mkdir -p $out/share/konsole-theme-nu
+    cp mod.nu $out/share/konsole-theme-nu/
+
+    # Create wrapper scripts for command-line usage
+    mkdir -p $out/bin
+
+    # Main script
+    cat > $out/bin/konsole-theme-nu << EOF
+#!/usr/bin/env bash
+exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod set-konsole-profile '\$1'"
+EOF
+    chmod +x $out/bin/konsole-theme-nu
+
+    # List profiles script
+    cat > $out/bin/list-konsole-profiles << EOF
+#!/usr/bin/env bash
+exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod list-konsole-profiles"
+EOF
+    chmod +x $out/bin/list-konsole-profiles
+
+    # Get current profile script
+    cat > $out/bin/get-konsole-profile << EOF
+#!/usr/bin/env bash
+exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod get-konsole-profile"
+EOF
+    chmod +x $out/bin/get-konsole-profile
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A nushell package for switching Konsole color profiles";
+    homepage = "https://github.com/wvhulle/konsole-theme-nu";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.wvhulle ];
+    platforms = lib.platforms.linux;
+    mainProgram = "konsole-theme-nu";
+  };
+}
\ No newline at end of file
