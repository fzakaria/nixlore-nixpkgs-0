From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-diffutils: fix darwin tests
Date: Thu, 12 Nov 2026 19:22:01 +0000
Message-ID: <587325.patch.9986d5d0f6cc@nixpkgs.nixlore.dev>
In-Reply-To: <587325@nixpkgs.nixlore.dev>
References: <587325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587325/commits/9986d5d0f6cc2f3e6403bf7a4bd52ea034d81175
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/uu/uutils-diffutils/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/uu/uutils-diffutils/package.nix b/pkgs/by-name/uu/uutils-diffutils/package.nix
index 860aa967de3f..d28bbc57e474 100644
--- a/pkgs/by-name/uu/uutils-diffutils/package.nix
+++ b/pkgs/by-name/uu/uutils-diffutils/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
   nix-update-script,
@@ -18,6 +19,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-aeJKosJNmpbhcjXcbudgw20+q/oBmPgqJItNCTGjH2A=";
 
+  # The tests call GNU patch by its Homebrew name on macOS; stdenv's patch is GNU patch
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/utils.rs \
+      --replace-fail '"gpatch"' '"patch"'
+  '';
+
   checkFlags = [
     # called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
     "--skip=ed_diff::tests::test_permutations"
