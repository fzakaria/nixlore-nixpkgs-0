From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-support/rustc-wrapper: override link-self-contained
Date: Mon, 23 Nov 2026 00:05:13 +0000
Message-ID: <591914.patch.9f5abd14a921@nixpkgs.nixlore.dev>
In-Reply-To: <591914@nixpkgs.nixlore.dev>
References: <591914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591914/commits/9f5abd14a9213d50d42494dfa75f24dd6bc99927
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some projects put "-C link-self-contained=yes" in the per-target
rustflags in their .cargo/config.toml[1]. We always want to use the
system libc and libunwind, not anything shipped with rustc, so make
sure to turn this back off for all (dynamic and static) musl targets.

[1]: https://github.com/BurntSushi/ripgrep/commit/c33f6237199cd3ae
---
 pkgs/build-support/rust/rustc-wrapper/default.nix      | 8 +++++---
 pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh | 4 ++--
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
index 6b4de1c2964d..da16ca2db243 100644
--- a/pkgs/build-support/rust/rustc-wrapper/default.nix
+++ b/pkgs/build-support/rust/rustc-wrapper/default.nix
@@ -25,9 +25,11 @@ let
   # applied to the target.  It's fine to do this for -crt-static,
   # because rustc does not support +crt-static host platforms
   # anyway.
-  defaultArgs = lib.optionalString (
-    with rustc-unwrapped.stdenv.targetPlatform; isMusl && !isStatic
-  ) "-C target-feature=-crt-static";
+  defaultArgs = lib.concatStringsSep " " (
+    with rustc-unwrapped.stdenv.targetPlatform;
+    lib.optional isMusl "-C link-self-contained=no"
+    ++ lib.optional (isMusl && !isStatic) "-C target-feature=-crt-static"
+  );
 in
 runCommand "${rustc-unwrapped.pname}-wrapper-${rustc-unwrapped.version}"
   {
diff --git a/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh b/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh
index ecc52ec64bf0..90428c63664c 100644
--- a/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh
+++ b/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh
@@ -27,8 +27,8 @@ while [[ $# -gt 0 ]]; do
     shift
 done
 
-extraBefore=(@defaultArgs@ "${defaultSysroot[@]}")
-extraAfter=($@extraFlagsVar@)
+extraBefore=("${defaultSysroot[@]}")
+extraAfter=(@defaultArgs@ $@extraFlagsVar@)
 
 # Optionally print debug info.
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
