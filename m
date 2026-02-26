From: =?utf-8?q?Ila=C3=AF_Deutel?= <root@ilai.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nano-syntax-highlighting: init at 2025.07.01
Date: Thu, 26 Feb 2026 01:15:31 +0000
Message-ID: <494207.patch.13fd917010c0@nixpkgs.nixlore.dev>
In-Reply-To: <494207@nixpkgs.nixlore.dev>
References: <494207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494207/commits/13fd917010c0c8e67092d88c7e46c1937fad0b17
X-GitHub-Login: ilai-deutel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../na/nano-syntax-highlighting/package.nix   | 66 +++++++++++++++++++
 .../nano-syntax-highlighting/test-syntax.exp  | 42 ++++++++++++
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/na/nano-syntax-highlighting/package.nix
 create mode 100755 pkgs/by-name/na/nano-syntax-highlighting/test-syntax.exp

diff --git a/pkgs/by-name/na/nano-syntax-highlighting/package.nix b/pkgs/by-name/na/nano-syntax-highlighting/package.nix
new file mode 100644
index 000000000000..e832ad117dad
--- /dev/null
+++ b/pkgs/by-name/na/nano-syntax-highlighting/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  runCommand,
+  writeScriptBin,
+  expect,
+  nano,
+}:
+stdenv.mkDerivation (finalAttrs: rec {
+  pname = "nano-syntax-highlighting";
+  version = "2025.07.01";
+
+  src = fetchFromGitHub {
+    owner = "galenguyer";
+    repo = pname;
+    tag = version;
+    hash = "sha256-+ydaxjF0CzARxyJU9h1Iq2Yj5JgtAd59sf9yH+PyavY=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share
+
+    install *.nanorc $out/share/
+  '';
+
+  passthru = {
+    tests.noSyntaxError =
+      let
+        expectScript = writeScriptBin "${pname}-test-syntax.exp" (builtins.readFile ./test-syntax.exp);
+      in
+      (runCommand "${pname}-test-noSyntaxError"
+        {
+          nativeBuildInputs = [
+            expect
+            nano
+          ];
+        }
+        ''
+          set -euo pipefail
+          # For each nanorc file and each syntax, execute text-syntax.exp
+          for nanorcPath in ${finalAttrs.finalPackage}/share/*.nanorc; do
+            nano --rcfile "$nanorcPath" --listsyntaxes \
+            | tail --lines +2 \
+            | xargs --max-args 1 expect -f ${expectScript}/bin/${pname}-test-syntax.exp "$nanorcPath"
+          done;
+          touch $out
+        ''
+      );
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Improved Nano Syntax Highlighting Files, fork of nanorc";
+    homepage = "https://github.com/galenguyer/nano-syntax-highlighting";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      ilai-deutel
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/na/nano-syntax-highlighting/test-syntax.exp b/pkgs/by-name/na/nano-syntax-highlighting/test-syntax.exp
new file mode 100755
index 000000000000..dfea82378a71
--- /dev/null
+++ b/pkgs/by-name/na/nano-syntax-highlighting/test-syntax.exp
@@ -0,0 +1,42 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -p expect -p nano -i "expect -f"
+
+proc abort {error} {
+    puts stderr "\n\n\033\[31m$error\033\[39m"
+    exit 1
+}
+
+if {$argc != 2} {
+    abort [format "Usage: %s <nanorcPath> <syntaxName>" [file tail "$argv0"]]
+}
+lassign $argv nanorcPath syntaxName
+
+puts stderr "Testing $syntaxName ($nanorcPath)"
+
+set timeout 10
+# Ensure nano generates ANSI colors so that we can detect errors
+set env(TERM) xterm-256color
+spawn nano --rcfile "$nanorcPath" --syntax "$syntaxName"
+# Send Ctrl-X (exit)
+send "\030"
+lassign [wait] _ _ osError exitCode
+
+if {$osError == -1} {
+    abort "errno: $exitCode"
+} elseif {$exitCode != 0} {
+    abort "nano exited with status $exitCode"
+}
+
+expect {
+    # Check for errors printed to stderr after the nano buffer is closed
+    # Example: "Error in /nix/store/.../nano.nanorc on line 26: Color 'normal' takes no prefix"
+    -re {Error.*} {
+      abort $expect_out(0,string)
+    }
+
+    # Check for Nano status bar errors (red background: \033[41m)
+    # Example: "Unknown syntax name: Invalid"
+    -re {\e\[41m[\s\[]*([^\e]*?)[\s\]]*\e} {
+      abort $expect_out(1,string)
+    }
+}
