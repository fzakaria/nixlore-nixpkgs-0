From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] nixos-vars: remove the unused --yes option
Date: Wed, 29 Jul 2026 18:51:56 +0000
Message-ID: <547171.patch.7383c891027b@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/7383c891027b84ebe6aab19a0a02309a98e3eca6
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/nix_vars/args.py | 1 -
 pkgs/by-name/ni/nixos-vars/nix_vars/cli.py  | 7 -------
 2 files changed, 8 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
index d6068aa39d64..07128592d3d3 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
@@ -12,7 +12,6 @@ class VarsArgs:
 	attr: Optional[str]
 	disable_sandbox: bool
 	dry_run: bool
-	yes: bool
 	local: Optional[str]  # "deploy" only
 	generators: List[str]  # "generate" only
 	command: str  # gotta figure out how to type this properly
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
index 3b354e496ec7..a5431996d7f7 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
@@ -51,13 +51,6 @@ def common_args(parser: argparse.ArgumentParser):
 		help="Print what would be done without executing",
 	)
 
-	parser.add_argument(
-		"-y",
-		"--yes",
-		action="store_true",
-		help="Automatically confirm all backend execution prompts (dangerous)",
-	)
-
 	parser.add_argument(
 		"--no-sandbox",
 		action="store_true",
