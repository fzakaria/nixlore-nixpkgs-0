From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] nixos-vars: make a few more things optional, and start working on the --set arg
Date: Wed, 29 Jul 2026 18:52:02 +0000
Message-ID: <547171.patch.5bbdc9100ac9@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/5bbdc9100ac9b4c74db61cdd9df9a9bb95858e76
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/vars.nix                 |  4 ++--
 .../ni/nixos-vars/example/config/default.nix    |  2 +-
 pkgs/by-name/ni/nixos-vars/nix_vars/args.py     | 17 +++++++++++++++++
 pkgs/by-name/ni/nixos-vars/nix_vars/cli.py      | 15 ++++++++++++---
 pkgs/by-name/ni/nixos-vars/nix_vars/config.py   |  4 ++--
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py     | 12 +++++++++++-
 6 files changed, 45 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
index 55fc3298c38e..00e0f2c222a5 100644
--- a/nixos/modules/security/vars.nix
+++ b/nixos/modules/security/vars.nix
@@ -31,7 +31,7 @@ let
           default = name;
         };
 
-        get = delayedPackage ''
+        get = nullableDelayedPackage ''
           Given $1=gen_name and $2=file_name, the script retrieves the
           respective secret to $out.
         '';
@@ -75,7 +75,7 @@ let
           idempotent.
         '';
 
-        deploy = delayedPackage ''
+        deploy = nullableDelayedPackage ''
           Deploys every available file to the given machine. Any additional
           information required by the deploy script can be provided by the user
           through environment variables.
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/default.nix b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
index cd2d00fe4aa6..0bd32e224bb7 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
@@ -60,7 +60,7 @@
         pkgs.writeScript "gen-derived" ''
           #!/bin/sh
           export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
-          cat $in/derived2/derived > $out/derived
+          cat $in/derived/derived > $out/derived
         '';
     };
   };
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
index 07128592d3d3..2892c144da01 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/args.py
@@ -14,6 +14,7 @@ class VarsArgs:
 	dry_run: bool
 	local: Optional[str]  # "deploy" only
 	generators: List[str]  # "generate" only
+	set: Mapping[str, str]  # "generate" only
 	command: str  # gotta figure out how to type this properly
 	verbose: str
 
@@ -25,6 +26,22 @@ class VarsArgs:
 		if "local" not in d:
 			d["local"] = None
 
+		setArgDict = dict()
+		if "set" not in d:
+			for arg in d["set"]:
+				try:
+					key, value = arg.split(",")
+					if key in setArgDict:
+						raise VarsError(
+							f"Multiple --set arguments received for generator '{key}'"
+						)
+					setArgDict[key] = Path(value)
+				except ValueError:
+					raise VarsError(
+						f"--set expects key=value pairs: '{arg}' given"
+					)
+		d["set"] = setArgDict
+
 		args = VarsArgs(**d)
 
 		configSources = []
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
index a5431996d7f7..7d8b1d24463c 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/cli.py
@@ -74,9 +74,7 @@ def main() -> None:
 		title="commands", dest="command", required=True
 	)
 
-	eval_parser = subparsers.add_parser(
-		"evaluate", help="Evaluate configuration"
-	)
+	eval_parser = subparsers.add_parser("evaluate")
 
 	common_args(eval_parser)
 	gen_parser = subparsers.add_parser("generate", help="(Re)generate secrets")
@@ -85,6 +83,17 @@ def main() -> None:
 		"-g",
 		"--generator",
 		dest="generators",
+		metavar="<generator>",
+		type=str,
+		default=[],
+		action="append",
+		help="Generator(s) to force the regeneration of.",
+	)
+	gen_parser.add_argument(
+		"-s",
+		"--set",
+		dest="set",
+		metavar="<generator=path>",
 		type=str,
 		default=[],
 		action="append",
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/config.py b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
index 8f4450b2d30a..e9ccb0a0e952 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/config.py
@@ -31,13 +31,13 @@ class VarsPrompt:
 @dataclass
 class VarsGeneratorBackend:
 	name: str
-	get: str
+	get: Optional[str]
 	set: str
 	exists: str
 	delete: Optional[str]
 	list: Optional[str]
 	fixup: Optional[str]
-	deploy: str
+	deploy: Optional[str]
 	deployLocal: Optional[str]
 
 	def from_jsom(name: str, json: Any) -> Self:
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
index 11020608f6f5..1fcd2b2b5c37 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -63,6 +63,11 @@ def get_secret(
 	out: Path,
 ):
 	backend = config.generatorBackends[generator.backend]
+	if backend.get is None:
+		raise VarsError(
+			f"Backend '{backend.name}' has no 'get' script, yet the generator ''{generator.name}' requires one"
+		)
+
 	binary = build_binary(backend.get)
 	try:
 		env = os.environ.copy()
@@ -192,8 +197,13 @@ def deploy_secrets(
 	for generator, filename in files:
 		inputLines.append(f"{generator} {filename}")
 
-	local = args.local is not None and backend.deployLocal is not None
+	local = args.local is not None
 	script = backend.deployLocal if local else backend.deploy
+	if script is None:
+		scriptName = "deployLocal" if local else "deploy"
+		raise VarsError(
+			f"Backend '{backend.name}' has no '{scriptName}' script, yet the generator ''{generator.name}' requires one"
+		)
 
 	binary = build_binary(script)
 	try:
