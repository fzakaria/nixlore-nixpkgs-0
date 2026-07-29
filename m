From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] nixos-vars: implement age backend local deployments & pass file list to deploy scripts
Date: Wed, 29 Jul 2026 18:51:52 +0000
Message-ID: <547171.patch.e2e957a47150@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/e2e957a47150a24479d1c212adb376e4ae459d54
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-vars/example/config/backend-age.nix |  4 +-
 .../nixos-vars/example/config/backend-age.py  | 40 +++++++++++++++----
 pkgs/by-name/ni/nixos-vars/nix_vars/exec.py   | 11 ++++-
 3 files changed, 45 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
index 6a26a63f3c36..7b3372df7f3a 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
@@ -19,7 +19,7 @@ let
       ))
     ];
 
-    inherit (cfg) hostDirectory;
+    inherit (cfg) hostDirectory targetDirectory;
   };
 
   # We bake the configuration and required command into the script that calls
@@ -118,9 +118,9 @@ in
     list = pkgs: ageScript pkgs "list";
     delete = pkgs: ageScript pkgs "delete";
     fixup = pkgs: ageScript pkgs "fixup";
+    deployLocal = pkgs: ageScript pkgs "deploy-local";
 
     deploy = unimplemented;
-    deployLocal = unimplemented;
 
     generatorModule = {
       options.age = {
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
index 20b6f37a74e3..1c445ddac01a 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
@@ -35,23 +35,31 @@ fixup_parser = subparsers.add_parser("fixup")
 fixup_parser.add_argument("generator")
 fixup_parser.add_argument("filename")
 
+deploy_local_parser = subparsers.add_parser("deploy-local")
+deploy_local_parser.add_argument("system_root", type=Path)
+
 args = vars(parser.parse_args())
 
 with open(args["config"]) as f:
 	config = json.loads(f.read())
 
 hostDirectory = Path(config["hostDirectory"])
+targetDirectory = Path(config["targetDirectory"])
 
 
-def hostSecretPath(generator=args["generator"], filename=args["filename"]):
+def hostSecretPath(generator, filename):
 	return hostDirectory / "generators" / generator / "files" / filename
 
 
+def targetSecretPath(systemRoot, generator, filename):
+	# TODO: is there a better way to do this?
+	return Path(f"{systemRoot}{targetDirectory / generator / filename}")
+
+
 def listHostSecrets():
 	out = []
-	base = hostDirectory
-	if base.exists():
-		for generator in base.iterdir():
+	if hostDirectory.exists():
+		for generator in hostDirectory.iterdir():
 			for file in (generator / "files").iterdir():
 				out.append((generator.name, file.name))
 	return out
@@ -74,7 +82,7 @@ def getSecret(generator, file, outPath):
 
 def setSecret(generator, filename, inPath):
 	outPath = hostSecretPath(generator, filename)
-	outPath.parent.mkdir(parents=True, exist_ok=True)
+	outPath.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
 
 	command = ["age", "--encrypt", "--output", outPath]
 	for publicKey in config["generators"][generator]["publicKeys"]:
@@ -90,13 +98,13 @@ if args["command"] == "get":
 elif args["command"] == "set":
 	setSecret(args["generator"], args["filename"], os.environ["in"])
 elif args["command"] == "exists":
-	if not hostSecretPath().exists():
+	if not hostSecretPath(args["generator"], args["filename"]).exists():
 		sys.exit(42)
 elif args["command"] == "list":
 	for generator, filename in listHostSecrets():
 		print(f"{generator} {filename}")
 elif args["command"] == "delete":
-	hostSecretPath().unlink(missing_ok=True)
+	hostSecretPath(args["generator"], args["filename"]).unlink(missing_ok=True)
 elif args["command"] == "fixup":
 	with tempfile.NamedTemporaryFile() as fp:
 		fp = Path(fp.name)
@@ -104,3 +112,21 @@ elif args["command"] == "fixup":
 		filename = args["filename"]
 		getSecret(generator, filename, fp)
 		setSecret(generator, filename, fp)
+elif args["command"] == "deploy-local":
+	systemRoot = args["system_root"]
+	if not systemRoot.exists():
+		raise f"Directory '{systemRoot}' does not exist"
+	for line in sys.stdin:
+		if not line:
+			continue
+		parts = line.strip().split()
+		if len(parts) == 2:
+			[generator, filename] = parts
+			inPath = hostSecretPath(generator, filename)
+			if not inPath.exists():
+				raise f"Missing secret file '{generator}/{filename}'"
+			outPath = targetSecretPath(systemRoot, generator, filename)
+			outPath.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
+			inPath.copy(outPath)
+		else:
+			raise f"Malformed input for deployLocal command: {line}"
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
index 9be919c192d8..94029170354c 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/exec.py
@@ -187,6 +187,14 @@ def deploy_secrets(
 	config: VarsConfig,
 	backend: VarsGeneratorBackend,
 ):
+	inputLines = []
+	for generator in config.generators.values():
+		if generator.backend != backend.name:
+			continue
+		for file in generator.files.values():
+			if file.deploy:
+				inputLines.append(f"{generator.name} {file.name}")
+
 	local = args.local is not None and backend.deployLocal is not None
 	script = backend.deployLocal if local else backend.deploy
 
@@ -194,6 +202,7 @@ def deploy_secrets(
 	try:
 		subprocess.run(
 			[binary, args.local] if local else [binary],
+			input="\n".join(inputLines),
 			capture_output=not args.verbose,
 			text=True,
 			check=True,
@@ -274,7 +283,7 @@ def rebuild_order(
 
 
 def fixup_all(args: VarsArgs, config: VarsConfig):
-	print("Running fixup scripts...")
+	print("Running fixup scripts:")
 	if args.dry_run:
 		return
 
