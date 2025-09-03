From: "Jack Maloney" <jmmaloney4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: fix "Failed to change directory" error on startup
Date: Wed, 03 Sep 2025 21:42:04 +0000
Message-ID: <439989.patch.5354ca8fae45@nixpkgs.nixlore.dev>
In-Reply-To: <439989@nixpkgs.nixlore.dev>
References: <439989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439989/commits/5354ca8fae453ca3a40e07436bd334aa03d76a90
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The opencode binary compiled with bun has a path resolution bug where
it tries to chdir() to its own executable file instead of its directory
when run without arguments. This is caused by bun's virtual filesystem
path resolution in compiled executables.

Fixed by creating a wrapper script that automatically passes "--" when
no arguments are provided, which bypasses the problematic default path
logic while preserving all other functionality.

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 pkgs/by-name/op/opencode/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 4aed8ca2fd2b..58cd5fd2a008 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -145,11 +145,22 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontStrip = true;
 
   installPhase = ''
-    runHook preInstall
-
-    install -Dm755 opencode $out/bin/opencode
-
-    runHook postInstall
+        runHook preInstall
+
+        install -Dm755 opencode $out/bin/.opencode-unwrapped
+
+        # Create wrapper script that adds -- when no arguments provided
+        cat > $out/bin/opencode << EOF
+    #!/bin/bash
+    if [ \$# -eq 0 ]; then
+        exec "$out/bin/.opencode-unwrapped" --
+    else
+        exec "$out/bin/.opencode-unwrapped" "\$@"
+    fi
+    EOF
+        chmod +x $out/bin/opencode
+
+        runHook postInstall
   '';
 
   # Execution of commands using bash-tool fail on linux with
