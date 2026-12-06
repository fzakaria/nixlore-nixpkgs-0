From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: fix conditional involving warning suppression
Date: Sun, 06 Dec 2026 21:00:16 +0000
Message-ID: <598456.patch.ac1c24cfe5b7@nixpkgs.nixlore.dev>
In-Reply-To: <598456@nixpkgs.nixlore.dev>
References: <598456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598456/commits/ac1c24cfe5b7fe4b995015fb97dbe65b40f93f04
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING is supposed to just avoid
a warning, but because of how the conditional was written setting the
environment variable caused the `elif` branch to run (which adds `target
<default> <machineFlags>`). This fixes the conditional.

Follow-up to 2a23ed26a92c
---
 pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
index d5515604c0bc..28aa531f5061 100644
--- a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
+++ b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
@@ -26,8 +26,10 @@ while (("$n" < "$nParams")); do
     esac
 done
 
-if $targetPassed && [[ "$targetValue" != "@defaultTarget@" ]] && (( "${NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING:-0}" < 1 )); then
-    echo "Warning: supplying the --target $targetValue != @defaultTarget@ argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead." >&2
+if $targetPassed && [[ "$targetValue" != "@defaultTarget@" ]]; then
+    if (( "${NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING:-0}" < 1 )); then
+        echo "Warning: supplying the --target $targetValue != @defaultTarget@ argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead." >&2
+    fi
 elif [[ $0 != *cpp ]]; then
     extraBefore+=(-target @defaultTarget@ @machineFlags@)
 
