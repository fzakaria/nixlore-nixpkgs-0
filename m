From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/rustc-wrapper: override crt-static more forcefully
Date: Sun, 22 Nov 2026 15:18:30 +0000
Message-ID: <591764.patch.2a02eda137c8@nixpkgs.nixlore.dev>
In-Reply-To: <591764@nixpkgs.nixlore.dev>
References: <591764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591764/commits/2a02eda137c8c3ad66da1cec3d169f417839e84c
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some projects now set +crt-static in their .cargo/config.toml[1][2],
which overrides the -crt-static flag from the current rustc-wrapper.
Move our flag to the end of the command line so it overrides whatever
the project set. Also override link-self-contained for similar reasons.

[1]: https://github.com/BurntSushi/ripgrep/commit/c33f6237199cd3ae6f884f5fe0f6ccf57f805a28
[2]: https://github.com/nextest-rs/nextest/commit/e55e1e99d07fa98dfb792a512606f4d943608848
---
 pkgs/build-support/rust/rustc-wrapper/default.nix      | 2 +-
 pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
index 6b4de1c2964d..d568aafb0cee 100644
--- a/pkgs/build-support/rust/rustc-wrapper/default.nix
+++ b/pkgs/build-support/rust/rustc-wrapper/default.nix
@@ -27,7 +27,7 @@ let
   # anyway.
   defaultArgs = lib.optionalString (
     with rustc-unwrapped.stdenv.targetPlatform; isMusl && !isStatic
-  ) "-C target-feature=-crt-static";
+  ) "-C link-self-contained=no -C target-feature=-crt-static";
 in
 runCommand "${rustc-unwrapped.pname}-wrapper-${rustc-unwrapped.version}"
   {
diff --git a/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh b/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh
index d006a38032bd..5c51cc64a830 100644
--- a/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh
+++ b/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh
@@ -13,8 +13,8 @@ for arg; do
     esac
 done
 
-extraBefore=(@defaultArgs@ "${defaultSysroot[@]}")
-extraAfter=($@extraFlagsVar@)
+extraBefore=("${defaultSysroot[@]}")
+extraAfter=(@defaultArgs@ $@extraFlagsVar@)
 
 # Optionally print debug info.
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
