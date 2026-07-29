From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] nixos-vars: Add bubblewrap support
Date: Wed, 29 Jul 2026 18:51:35 +0000
Message-ID: <547171.patch.af07a3cdcd14@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/af07a3cdcd1490c824d589bd57d74451d606fff4
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/nix_vars/args.py   |  1 +
 pkgs/by-name/ni/nixos-vars/nix_vars/cli.py    |  7 ++++
 .../ni/nixos-vars/nix_vars/generate.py        | 42 +++++++++++++++----
 pkgs/by-name/ni/nixos-vars/shell.nix          |  1 +
 4 files changed, 44 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
index ee02ffcfbad5..ca193055d6a4 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
@@ -10,6 +10,7 @@ class VarsArgs:
 	flake: Optional[str]
 	json: Optional[str]
 	attr: Optional[str]
+	disable_sandbox: bool
 	dry_run: bool
 	yes: bool
 	generators: Optional[List[str]]
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
index f4fd12850746..6056610deb0e 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
@@ -57,6 +57,13 @@ def common_args(parser: argparse.ArgumentParser):
 		help="Automatically confirm all backend execution prompts (dangerous)",
 	)
 
+	parser.add_argument(
+		"--no-sandbox",
+		action="store_true",
+		dest="disable_sandbox",
+		help="Do not run the generator scripts inside bubblewrap",
+	)
+
 
 def main() -> None:
 	parser = argparse.ArgumentParser(description="vars-ng-ng CLI")
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
index 5c18be3f1fb5..72f6b707f259 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/generate.py
@@ -47,13 +47,41 @@ def generate_vars(args: VarsArgs, config: VarsConfig):
 						)
 
 			try:
-				subprocess.run(
-					[binary],
-					env={"in": in_dir, "out": out_dir},
-					capture_output=True,
-					check=True,
-					text=True,
-				)
+				if args.disable_sandbox:
+					subprocess.run(
+						[binary],
+						env={"in": in_dir, "out": out_dir},
+						capture_output=True,
+						check=True,
+						text=True,
+					)
+				else:
+					subprocess.run(
+						[
+							"bwrap",
+							"--unshare-all",
+							"--ro-bind",
+							in_dir,
+							in_dir,
+							"--ro-bind",
+							"/nix/store",
+							"/nix/store",
+							"--bind",
+							out_dir,
+							out_dir,
+							"--clearenv",
+							"--setenv",
+							"in",
+							in_dir,
+							"--setenv",
+							"out",
+							out_dir,
+							binary,
+						],
+						capture_output=True,
+						check=True,
+						text=True,
+					)
 			except subprocess.CalledProcessError as e:
 				raise VarsError(f"Error generating '{entry}': {e.stderr}")
 
diff --git a/pkgs/by-name/ni/nixos-vars/shell.nix b/pkgs/by-name/ni/nixos-vars/shell.nix
index f730333cc4e2..756ec71fc589 100644
--- a/pkgs/by-name/ni/nixos-vars/shell.nix
+++ b/pkgs/by-name/ni/nixos-vars/shell.nix
@@ -8,6 +8,7 @@ in
 pkgs.mkShell {
   packages = [
     pkgs.python3
+    pkgs.bubblewrap
     pkgs.ruff # Formatter
   ];
 }
