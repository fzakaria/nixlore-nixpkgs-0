From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] turbo-unwrapped: update updateScript
Date: Sun, 05 Jul 2026 12:01:52 +0000
Message-ID: <538655.patch.b9e896cce48f@nixpkgs.nixlore.dev>
In-Reply-To: <538655@nixpkgs.nixlore.dev>
References: <538655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538655/commits/b9e896cce48f2b0ac0ec54549b3b3fd530cf94d3
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turbo-unwrapped/package.nix |  8 ++------
 pkgs/by-name/tu/turbo-unwrapped/update.sh   | 12 ++++++++++++
 2 files changed, 14 insertions(+), 6 deletions(-)
 create mode 100755 pkgs/by-name/tu/turbo-unwrapped/update.sh

diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 8c3b581be4d1..3403b1d0b8bd 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   installShellFiles,
   llvmPackages,
-  nix-update-script,
   protobuf,
   rustPlatform,
   xcbuild,
@@ -83,11 +82,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--use-github-releases"
-      ];
-    };
+    inherit ghostty-src ghostty-deps;
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/tu/turbo-unwrapped/update.sh b/pkgs/by-name/tu/turbo-unwrapped/update.sh
new file mode 100755
index 000000000000..4b4d1a0aa741
--- /dev/null
+++ b/pkgs/by-name/tu/turbo-unwrapped/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update gnugrep gnused
+
+set -euo pipefail
+
+nix-update turbo-unwrapped
+
+src="$(nix-build --no-out-link -A turbo-unwrapped.src)"
+rev=$(grep "const GHOSTTY_COMMIT" "$src/crates/libghostty-vt-sys/build.rs" | cut -d '"' -f2)
+sed -i -E "s|\brev = \".*\";|rev = \"$rev\";|" "pkgs/by-name/tu/turbo-unwrapped/package.nix"
+
+nix-update turbo-unwrapped --no-src --custom-dep ghostty-src --custom-dep ghostty-deps
