From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scx.rustcheds: 1.1.4 -> 1.1.5
Date: Sun, 29 Nov 2026 15:17:06 +0000
Message-ID: <595076.patch.81accb59ca7d@nixpkgs.nixlore.dev>
In-Reply-To: <595076@nixpkgs.nixlore.dev>
References: <595076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595076/commits/81accb59ca7db35eeea6db15fe0911ef0b84e952
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index cd5f2678bccd..99a5424b73b3 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -10,23 +10,22 @@
   zstd,
   fetchFromGitHub,
   protobuf,
-  libseccomp,
   nix-update-script,
   nixosTests,
   openssl,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scx_rustscheds";
-  version = "1.1.4";
+  version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "sched-ext";
     repo = "scx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V+YokID74tDLR1urSeinsX3HePLBP9HFeo/NYMolH1A=";
+    hash = "sha256-7UkjIKpuyqcCiS7lU0QedsmUdfmffrdISrH+a9YYNVk=";
   };
 
-  cargoHash = "sha256-ZXn8wko5rthNkpu6BaVciKDYb1CXUQvfSmH3iSSjLZ0=";
+  cargoHash = "sha256-ewOWDef+YKKbGBdImQUIpIm918T5hz2VCPAiCL0mLZ4=";
 
   nativeBuildInputs = [
     pkg-config
@@ -39,7 +38,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     elfutils
     zlib
     zstd
-    libseccomp
     openssl
   ];
 
@@ -64,17 +62,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     # we don't need these
-    rm $out/bin/{scx_arena_selftests,vmlinux_docify,xtask}
+    rm $out/bin/{scx_arena_*selftests,vmlinux_docify,xtask}
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd scxtop \
       --bash <($out/bin/scxtop generate-completions --shell bash) \
       --fish <($out/bin/scxtop generate-completions --shell fish) \
       --zsh <($out/bin/scxtop generate-completions --shell zsh)
-    installShellCompletion --cmd scx_flow \
-      --bash <($out/bin/scx_flow --completions bash) \
-      --fish <($out/bin/scx_flow --completions fish) \
-      --zsh <($out/bin/scx_flow --completions zsh)
+    for sched in scx_flow scx_mlfq; do
+      installShellCompletion --cmd "$sched" \
+        --bash <("$out/bin/$sched" --completions bash) \
+        --fish <("$out/bin/$sched" --completions fish) \
+        --zsh <("$out/bin/$sched" --completions zsh)
+    done
   '';
 
   __structuredAttrs = true;
@@ -96,7 +96,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.tests.basic = nixosTests.scx-loader;
   passthru.updateScript = nix-update-script { };
   passthru.schedulers = [
-    "scx_arena_libarena_selftests" # tool
     "scx_beerland"
     "scx_bpfland"
     "scx_cake"
@@ -114,10 +113,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "scx_mlfq"
     "scx_nitosis"
     "scx_p2dq"
+    "scx_panda"
     "scx_pandemonium"
-    "scx_rlfifo"
-    "scx_rustland"
+    "scx_rburst"
+    "scx_reevdf"
+    "scx_rlocal"
     "scx_rusty"
+    "scx_rvtime"
     "scx_tickless"
   ];
 
@@ -125,7 +127,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Sched-ext Rust userspace schedulers";
     longDescription = ''
       This includes Rust based schedulers such as
-      scx_rustland, scx_bpfland, scx_lavd, scx_layered, scx_rlfifo.
+      scx_bpfland, scx_lavd, scx_layered.
 
       ::: {.note}
       Sched-ext schedulers are only available on kernels version 6.12 or later.
