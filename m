From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: fix runtime dependencies
Date: Sat, 21 Feb 2026 00:19:05 +0000
Message-ID: <492624.patch.fd65db15039f@nixpkgs.nixlore.dev>
In-Reply-To: <492624@nixpkgs.nixlore.dev>
References: <492624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492624/commits/fd65db15039f3ff70259e1999ed46843182e98d2
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index e2f1426fdf9c..61fbd6f78104 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -16,6 +16,7 @@
   replaceVars,
   noto-fonts-color-emoji,
   nixosTests,
+  xdg-utils,
 
   # command line arguments which are always set e.g "--password-store=kwallet6"
   commandLineArgs ? "",
@@ -109,6 +110,12 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     jq
   ];
+
+  # Signal executes `xdg-settings` on startup in the node process.
+  runtimeDependencies = [
+    xdg-utils
+  ];
+
   buildInputs = (lib.optional (!withAppleEmojis) noto-fonts-color-emoji-png);
 
   patches = [
