From: "Bryce Berger" <bryce.z.berger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: hooks: avoid fancy progress reporting by nextest
Date: Tue, 24 Feb 2026 13:01:49 +0000
Message-ID: <493654.patch.92a51cfbfe9b@nixpkgs.nixlore.dev>
In-Reply-To: <493654@nixpkgs.nixlore.dev>
References: <493654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493654/commits/92a51cfbfe9bd235e668c01128ad9b6ba27ede97
X-GitHub-Login: bryceberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [0.9.109], nextest added a `--show-progress=running` mode that
shows an interactive view of currently running tests. This is nice in
interactive use. However, it's very annoying when viewing logs after the
fact, such as through `nix log ...`.

`--show-progress=none` reverts to the simple interface, reporting a
single line for each test run with no control codes.

[0.9.109]: https://github.com/nextest-rs/nextest/releases/tag/cargo-nextest-0.9.109
---
 pkgs/build-support/rust/hooks/cargo-nextest-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
index 056f705fb89c..a0ac1df9d3c1 100644
--- a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
@@ -12,6 +12,7 @@ cargoNextestHook() {
     local flagsArray=(
         "--target" "@rustcTargetSpec@"
         "--offline"
+        "--show-progress=none"
     )
 
     if [[ -z ${dontUseCargoParallelTests-} ]]; then
