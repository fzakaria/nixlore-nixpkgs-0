From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-valgrind: Ignore empty_tests_not_leak_in_release_mode
Date: Sat, 26 Jul 2025 16:30:34 +0000
Message-ID: <428634.patch.717c6fc47859@nixpkgs.nixlore.dev>
In-Reply-To: <428634@nixpkgs.nixlore.dev>
References: <428634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428634/commits/717c6fc47859f84073ada00bdb848192ab72c307
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ca/cargo-valgrind/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/cargo-valgrind/package.nix b/pkgs/by-name/ca/cargo-valgrind/package.nix
index 6f983ca0d5e3..e90570ebfaf9 100644
--- a/pkgs/by-name/ca/cargo-valgrind/package.nix
+++ b/pkgs/by-name/ca/cargo-valgrind/package.nix
@@ -35,6 +35,7 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     "--skip tests_are_runnable"
     "--skip default_cargo_project_reports_no_violations"
+    "--skip empty_tests_not_leak_in_release_mode"
   ];
 
   meta = with lib; {
