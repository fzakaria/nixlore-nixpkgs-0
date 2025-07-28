From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-valgrind: add rustc-1.88 suppressions
Date: Mon, 28 Jul 2025 08:36:33 +0000
Message-ID: <429035.patch.aca3b120889a@nixpkgs.nixlore.dev>
In-Reply-To: <429035@nixpkgs.nixlore.dev>
References: <429035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429035/commits/aca3b120889a8d959a54efb0df427172daa0db3c
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove skipped tests that pass
- Suppressions only necessary with the NixOS rustc version
---
 pkgs/by-name/ca/cargo-valgrind/package.nix           | 12 +++++++-----
 .../by-name/ca/cargo-valgrind/suppressions-rust-1.88 | 11 +++++++++++
 2 files changed, 18 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-valgrind/suppressions-rust-1.88

diff --git a/pkgs/by-name/ca/cargo-valgrind/package.nix b/pkgs/by-name/ca/cargo-valgrind/package.nix
index 151709cecd67..8ce35bc05d3f 100644
--- a/pkgs/by-name/ca/cargo-valgrind/package.nix
+++ b/pkgs/by-name/ca/cargo-valgrind/package.nix
@@ -32,11 +32,13 @@ rustPlatform.buildRustPackage rec {
     wrapProgram $out/bin/cargo-valgrind --prefix PATH : ${lib.makeBinPath [ valgrind ]}
   '';
 
-  checkFlags = [
-    "--skip tests_are_runnable"
-    "--skip default_cargo_project_reports_no_violations"
-    "--skip empty_tests_not_leak_in_release_mode"
-  ];
+  # Valgrind detects a memory leak in the std library of rustc 1.88 in nixos,
+  # but not in the version available via rustup
+  # (https://github.com/NixOS/nixpkgs/issues/428375#issuecomment-3125921626).
+  # This suppresses reporting this leak.
+  postPatch = ''
+    cp ${./suppressions-rust-1.88} suppressions/rust-1.88
+  '';
 
   meta = with lib; {
     description = ''Cargo subcommand "valgrind": runs valgrind and collects its output in a helpful manner'';
diff --git a/pkgs/by-name/ca/cargo-valgrind/suppressions-rust-1.88 b/pkgs/by-name/ca/cargo-valgrind/suppressions-rust-1.88
new file mode 100644
index 000000000000..d469a0800e0f
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-valgrind/suppressions-rust-1.88
@@ -0,0 +1,11 @@
+{
+   Rust 1.88 standard library (NixOS)
+   Memcheck:Leak
+   match-leak-kinds: possible
+   fun:malloc
+   fun:_ZN3std6thread7current12init_current*.llvm.*
+   fun:_ZN3std4sync4mpmc7context7Context3new*
+   fun:_ZN3std3sys12thread_local6native4lazy20Storage$LT$T$C$D$GT$10initialize*
+   fun:_ZN3std4sync4mpmc4list16Channel$LT$T$GT$4recv*
+   fun:_ZN3std4sync4mpmc17Receiver$LT$T$GT$12recv_timeout*
+}
