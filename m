From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-parallel: 1.18.1 -> 1.20.0
Date: Sat, 06 Dec 2025 06:32:14 +0000
Message-ID: <468342.patch.ffe0a16706fe@nixpkgs.nixlore.dev>
In-Reply-To: <468342@nixpkgs.nixlore.dev>
References: <468342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468342/commits/ffe0a16706fef4b1abc32129dee5610b8132d49a
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skipped new test 'test_keep_order_with_sleep', uses FHS /bin/bash -
patching would break reproduceable build AFAICT
---
 pkgs/by-name/ru/rust-parallel/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
index 6ec4f01d2e87..7f1e1a5620e4 100644
--- a/pkgs/by-name/ru/rust-parallel/package.nix
+++ b/pkgs/by-name/ru/rust-parallel/package.nix
@@ -9,24 +9,25 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rust-parallel";
-  version = "1.18.1";
+  version = "1.20.0";
 
   src = fetchFromGitHub {
     owner = "aaronriekenberg";
     repo = "rust-parallel";
     rev = "v${version}";
-    hash = "sha256-4f/JE8KWYDdLwx+bCSSbz0Cpfy/g3WIaRzqCvUix4t0=";
+    hash = "sha256-osuuEYOktSMmpKURXvn0rWUeBgFV07aTeM8oxkiCe10=";
   };
 
-  cargoHash = "sha256-wJtXYx2mncOnnUep4CMFt+1mK1vMyhYFCQM/2B9m6zY=";
+  cargoHash = "sha256-20Lr7nRhr7Vrkk31iCioxmYpXYOfQFAmPkyHe1Nfijc=";
 
   postPatch = ''
     substituteInPlace tests/dummy_shell.sh \
-      --replace "/bin/bash" "${bash}/bin/bash"
+      --replace-fail "/bin/bash" "${bash}/bin/bash"
   '';
 
   checkFlags = [
     "--skip=runs_echo_commands_dry_run"
+    "--skip=test_keep_order_with_sleep"
 
     "--skip=runs_regex_command_with_dollar_signs"
     "--skip=runs_regex_from_command_line_args_nomatch_1"
