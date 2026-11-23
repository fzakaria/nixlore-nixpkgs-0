From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] build-support/rustc-wrapper: filter out "-C target-feature=+crt-static"
Date: Mon, 23 Nov 2026 00:05:12 +0000
Message-ID: <591914.patch.6d83b02ca723@nixpkgs.nixlore.dev>
In-Reply-To: <591914@nixpkgs.nixlore.dev>
References: <591914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591914/commits/6d83b02ca7233653518624647663dc6335c452a0
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some projects put "-C target-feature=+crt-static" in the per-target
rustflags in their .cargo/config.toml[1][2]. A +crt-static flag always
overrides -crt-static, regardless of argument order, so these projects
link static executables even when !targetPlatform.isStatic. Respecting
the nix target configuration requires filtering out this argument. It
is still necessary to pass an explicit "-C target-feature=-crt-static"
in rustc-wrapper in order to override the compiler's internal default.

[1]: https://github.com/BurntSushi/ripgrep/commit/c33f6237199cd3ae
[2]: https://github.com/nextest-rs/nextest/commit/e55e1e99d07fa98d
---
 .../rust/rustc-wrapper/rustc-wrapper.sh       | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh b/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh
index d006a38032bd..ecc52ec64bf0 100644
--- a/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh
+++ b/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh
@@ -1,16 +1,30 @@
 #!@shell@
 
 defaultSysroot=(@sysrootFlag@)
+filteredArgs=()
 
-for arg; do
-    case "$arg" in
+while [[ $# -gt 0 ]]; do
+    case "$1" in
+        -C)
+            if [[ "${2:-}" = "target-feature=+crt-static" ]]; then
+                shift 2
+                continue
+            fi
+            ;;
+        -Ctarget-feature=+crt-static)
+            shift
+            continue
+            ;;
         --sysroot|--sysroot=*)
             defaultSysroot=()
             ;;
         --)
+            filteredArgs+=("$@")
             break
             ;;
     esac
+    filteredArgs+=("$1")
+    shift
 done
 
 extraBefore=(@defaultArgs@ "${defaultSysroot[@]}")
@@ -20,10 +34,10 @@ extraAfter=($@extraFlagsVar@)
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
     echo "extra flags before to @prog@:" >&2
     printf "  %q\n" "${extraBefore[@]}" >&2
-    echo "original flags to @prog@:" >&2
-    printf "  %q\n" "$@" >&2
+    echo "filtered flags to @prog@:" >&2
+    printf "  %q\n" "${filteredArgs[@]}" >&2
     echo "extra flags after to @prog@:" >&2
     printf "  %q\n" "${extraAfter[@]}" >&2
 fi
 
-exec @prog@ "${extraBefore[@]}" "$@" "${extraAfter[@]}"
+exec @prog@ "${extraBefore[@]}" "${filteredArgs[@]}" "${extraAfter[@]}"
