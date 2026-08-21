From: "emmakloe" <jakosaemma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: share one rustc jobserver across the derivation
Date: Fri, 21 Aug 2026 15:23:36 +0000
Message-ID: <555095.patch.5d754baa3035@nixpkgs.nixlore.dev>
In-Reply-To: <555095@nixpkgs.nixlore.dev>
References: <555095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555095/commits/5d754baa3035f2d2cd70811b42c22d4dd02d11a7
X-GitHub-Login: emmakloe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without a jobserver rustc creates one of its own with a size
disregarding NIX_BUILD_CORES. A crate built with `codegenUnits > 1`
scales its codegen threads against that number instead of the cores nix
allocated to the build.

Create one fifo jobserver in the configure phase with a
size NIX_BUILD_CORES and export it through CARGO_MAKEFLAGS.

Also drop `-j` from the make invocation: a job count on make's
command line while a jobserver is inherited makes make
open a pool of its own.
---
 .../rust/build-rust-crate/build-crate.nix              |  2 +-
 .../rust/build-rust-crate/configure-crate.nix          | 10 ++++++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index 7cfd5f021e68..b075ab8f4028 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -271,7 +271,7 @@ in
           "$_i" "$_i" "$_i" "$_en" "$_ep"
         _i=$((_i + 1))
       done
-    } | make --no-print-directory -j"''${NIX_BUILD_CORES:-1}" -f -
+    } | MAKEFLAGS="$CARGO_MAKEFLAGS" make --no-print-directory -f -
   fi
 
   # Remove object files to avoid "wrong ELF type"
diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
index 6d7b530454d9..05934b238a29 100644
--- a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
@@ -179,6 +179,16 @@ in
   export RUSTC="rustc"
   export RUSTDOC="rustdoc"
 
+  # One jobserver for the whole derivation: without one rustc creates its own,
+  # and choose the number of jobs without regard to NIX_BUILD_CORES
+  RUSTC_JOBSERVER_FIFO="$NIX_BUILD_TOP/rustc-jobserver.fifo"
+  rm -f "$RUSTC_JOBSERVER_FIFO"
+  mkfifo "$RUSTC_JOBSERVER_FIFO"
+  exec {RUSTC_JOBSERVER_FD}<>"$RUSTC_JOBSERVER_FIFO"
+  printf '%*s' "$((NIX_BUILD_CORES > 1 ? NIX_BUILD_CORES - 1 : 0))" "" \
+    | tr ' ' '+' >&"$RUSTC_JOBSERVER_FD"
+  export CARGO_MAKEFLAGS="-j --jobserver-auth=fifo:$RUSTC_JOBSERVER_FIFO"
+
   BUILD=""
   if [[ ! -z "${build}" ]] ; then
      BUILD=${build}
