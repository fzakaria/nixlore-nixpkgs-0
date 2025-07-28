From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] konsole-theme-nu: init at 0.1.0
Date: Mon, 28 Jul 2025 14:06:58 +0000
Message-ID: <429101.patch.1616ad3d64d1@nixpkgs.nixlore.dev>
In-Reply-To: <429101@nixpkgs.nixlore.dev>
References: <429101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429101/commits/1616ad3d64d1a7d1d500d8b1dab5f96905719fc0
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 pkgs/by-name/ko/konsole-theme-nu/package.nix | 68 ++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ko/konsole-theme-nu/package.nix

diff --git a/pkgs/by-name/ko/konsole-theme-nu/package.nix b/pkgs/by-name/ko/konsole-theme-nu/package.nix
new file mode 100644
index 000000000000..35dfb51ff6bb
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
+        runHook preInstall
+
+        # Install the nushell module
+        mkdir -p $out/share/konsole-theme-nu
+        cp mod.nu $out/share/konsole-theme-nu/
+
+        # Create wrapper scripts for command-line usage
+        mkdir -p $out/bin
+
+        # Main script
+        cat > $out/bin/konsole-theme-nu << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod set-konsole-profile '\$1'"
+    EOF
+        chmod +x $out/bin/konsole-theme-nu
+
+        # List profiles script
+        cat > $out/bin/list-konsole-profiles << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod list-konsole-profiles"
+    EOF
+        chmod +x $out/bin/list-konsole-profiles
+
+        # Get current profile script
+        cat > $out/bin/get-konsole-profile << EOF
+    #!/usr/bin/env bash
+    exec ${nushell}/bin/nu -c "use $out/share/konsole-theme-nu/mod.nu; mod get-konsole-profile"
+    EOF
+        chmod +x $out/bin/get-konsole-profile
+
+        runHook postInstall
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
