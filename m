From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] scala-cli: test installed completions
Date: Fri, 14 Aug 2026 21:12:50 +0000
Message-ID: <552789.patch.d3d6c3bd2a82@nixpkgs.nixlore.dev>
In-Reply-To: <552789@nixpkgs.nixlore.dev>
References: <552789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552789/commits/d3d6c3bd2a820b2a0c0b003e8553978d1786df76
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parses each completion with the shell it targets, and checks none of them
names a store path: postFixup generates them by running the binary, whose
$0 lands in the output, so it copies the binary somewhere called
scala-cli and puts that on PATH first. Nothing noticed if that regressed.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sc/scala-cli/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/by-name/sc/scala-cli/package.nix b/pkgs/by-name/sc/scala-cli/package.nix
index 0e2ddfcaa4e2..a2bba1b48c11 100644
--- a/pkgs/by-name/sc/scala-cli/package.nix
+++ b/pkgs/by-name/sc/scala-cli/package.nix
@@ -10,6 +10,9 @@
   callPackage,
   jre,
   testers,
+  runCommand,
+  zsh,
+  fish,
 }:
 
 let
@@ -104,5 +107,30 @@ stdenv.mkDerivation (finalAttrs: {
       package = finalAttrs.finalPackage;
       command = "scala-cli version --offline";
     };
+
+    tests.completions =
+      runCommand "${pname}-completions"
+        {
+          nativeBuildInputs = [
+            zsh
+            fish
+          ];
+        }
+        ''
+          share=${finalAttrs.finalPackage}/share
+
+          bash -n "$share/bash-completion/completions/scala-cli.bash"
+          zsh -n "$share/zsh/site-functions/_scala-cli"
+          fish -n "$share/fish/vendor_completions.d/scala-cli.fish"
+
+          # postFixup generates these by running the binary, which puts $0 in the
+          # output; without the PATH dance there, these would name a store path.
+          if grep -r /nix/store "$share"; then
+            echo "the completions above name a store path instead of scala-cli" >&2
+            exit 1
+          fi
+
+          touch $out
+        '';
   };
 })
