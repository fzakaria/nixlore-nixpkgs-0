From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-valgrind: enable structuredAttrs, use nativeCheckInputs
Date: Sun, 18 Oct 2026 16:14:26 +0000
Message-ID: <575653.patch.5e1c66bc9d7f@nixpkgs.nixlore.dev>
In-Reply-To: <575653@nixpkgs.nixlore.dev>
References: <575653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575653/commits/5e1c66bc9d7fa223c093b32d7b3b2345b1f45c60
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-valgrind/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-valgrind/package.nix b/pkgs/by-name/ca/cargo-valgrind/package.nix
index bbd09f4deb7a..94d0e9e45e0d 100644
--- a/pkgs/by-name/ca/cargo-valgrind/package.nix
+++ b/pkgs/by-name/ca/cargo-valgrind/package.nix
@@ -25,6 +25,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper
+  ];
+
+  nativeCheckInputs = [
     valgrind # for tests where the executable is not wrapped yet
   ];
 
@@ -38,6 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=empty_tests_not_leak_in_release_mode"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = ''Cargo subcommand "valgrind": runs valgrind and collects its output in a helpful manner'';
     mainProgram = "cargo-valgrind";
