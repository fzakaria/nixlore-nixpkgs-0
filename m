From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] nixos-vars: reformat everything to match the root .editorconfig
Date: Wed, 29 Jul 2026 18:52:19 +0000
Message-ID: <547171.patch.d4ccad049a39@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/d4ccad049a3981b7ec1fcf7a7f90964bb2bbb4ed
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-vars/example/config/backend-age.py  | 152 +++---
 .../example/config/backend-plain.nix          |   2 +-
 .../ni/nixos-vars/src/nix_vars/__main__.py    |   2 +-
 .../ni/nixos-vars/src/nix_vars/args.py        | 110 ++--
 .../by-name/ni/nixos-vars/src/nix_vars/cli.py | 236 +++++----
 .../ni/nixos-vars/src/nix_vars/config.py      | 248 +++++----
 .../ni/nixos-vars/src/nix_vars/deploy.py      |  34 +-
 .../ni/nixos-vars/src/nix_vars/error.py       |   4 +-
 .../ni/nixos-vars/src/nix_vars/eval.py        |  60 +--
 .../ni/nixos-vars/src/nix_vars/exec.py        | 480 +++++++++---------
 pkgs/by-name/ni/nixos-vars/src/nix_vars/gc.py |  44 +-
 .../ni/nixos-vars/src/nix_vars/generate.py    | 282 +++++-----
 12 files changed, 818 insertions(+), 836 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
index fd303a4be034..832bc7efef10 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
@@ -10,9 +10,7 @@ from pathlib import Path
 parser = argparse.ArgumentParser(description="vars-age-backend")
 parser.add_argument("config")
 
-subparsers = parser.add_subparsers(
-	title="commands", dest="command", required=True
-)
+subparsers = parser.add_subparsers(title="commands", dest="command", required=True)
 
 get_parser = subparsers.add_parser("get")
 get_parser.add_argument("generator")
@@ -44,111 +42,111 @@ deploy_parser = subparsers.add_parser("deploy")
 args = vars(parser.parse_args())
 
 with open(args["config"]) as f:
-	config = json.loads(f.read())
+    config = json.loads(f.read())
 
 hostDirectory = Path(config["hostDirectory"])
 targetDirectory = Path(config["targetDirectory"])
 
 
 def hostSecretPath(generator, filename):
-	return hostDirectory / "generators" / generator / "files" / filename
+    return hostDirectory / "generators" / generator / "files" / filename
 
 
 def targetSecretPath(generator, filename):
-	return targetDirectory / generator / filename
+    return targetDirectory / generator / filename
 
 
 def listHostSecrets():
-	out = []
-	if hostDirectory.exists():
-		for generator in hostDirectory.iterdir():
-			for file in (generator / "files").iterdir():
-				out.append((generator.name, file.name))
-	return out
+    out = []
+    if hostDirectory.exists():
+        for generator in hostDirectory.iterdir():
+            for file in (generator / "files").iterdir():
+                out.append((generator.name, file.name))
+    return out
 
 
 def getSecret(generator, file, outPath):
-	identity = config["generators"][generator]["identity"]["host"]
-	command = [
-		"age",
-		"--decrypt",
-		"--identity",
-		identity,
-		"--output",
-		outPath,
-		hostSecretPath(generator, file),
-	]
+    identity = config["generators"][generator]["identity"]["host"]
+    command = [
+        "age",
+        "--decrypt",
+        "--identity",
+        identity,
+        "--output",
+        outPath,
+        hostSecretPath(generator, file),
+    ]
 
-	subprocess.run(command, check=True)
+    subprocess.run(command, check=True)
 
 
 def setSecret(generator, filename, inPath):
-	outPath = hostSecretPath(generator, filename)
-	outPath.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
+    outPath = hostSecretPath(generator, filename)
+    outPath.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
 
-	command = ["age", "--encrypt", "--output", outPath]
-	for publicKey in config["generators"][generator]["publicKeys"]:
-		command += ["--recipient", publicKey]
-	command += [inPath]
+    command = ["age", "--encrypt", "--output", outPath]
+    for publicKey in config["generators"][generator]["publicKeys"]:
+        command += ["--recipient", publicKey]
+    command += [inPath]
 
-	subprocess.run(command, check=True)
+    subprocess.run(command, check=True)
 
 
 if args["command"] == "get":
-	generator = args["generator"]
-	getSecret(generator, args["filename"], os.environ["out"])
+    generator = args["generator"]
+    getSecret(generator, args["filename"], os.environ["out"])
 elif args["command"] == "set":
-	setSecret(args["generator"], args["filename"], os.environ["in"])
+    setSecret(args["generator"], args["filename"], os.environ["in"])
 elif args["command"] == "exists":
-	if not hostSecretPath(args["generator"], args["filename"]).exists():
-		sys.exit(42)
+    if not hostSecretPath(args["generator"], args["filename"]).exists():
+        sys.exit(42)
 elif args["command"] == "list":
-	for generator, filename in listHostSecrets():
-		print(f"{generator} {filename}")
+    for generator, filename in listHostSecrets():
+        print(f"{generator} {filename}")
 elif args["command"] == "delete":
-	hostSecretPath(args["generator"], args["filename"]).unlink(missing_ok=True)
+    hostSecretPath(args["generator"], args["filename"]).unlink(missing_ok=True)
 elif args["command"] == "fixup":
-	with tempfile.NamedTemporaryFile() as fp:
-		fp = Path(fp.name)
-		generator = args["generator"]
-		filename = args["filename"]
-		getSecret(generator, filename, fp)
-		setSecret(generator, filename, fp)
+    with tempfile.NamedTemporaryFile() as fp:
+        fp = Path(fp.name)
+        generator = args["generator"]
+        filename = args["filename"]
+        getSecret(generator, filename, fp)
+        setSecret(generator, filename, fp)
 elif args["command"] == "deploy-local":
-	systemRoot = args["system_root"]
-	if not systemRoot.exists():
-		raise f"Directory '{systemRoot}' does not exist"
-	for line in sys.stdin:
-		if not line:
-			continue
-
-		parts = line.strip().split()
-		if len(parts) != 2:
-			raise f"Malformed input for deployLocal command: {line}"
-
-		[generator, filename] = parts
-		inPath = hostSecretPath(generator, filename)
-		if not inPath.exists():
-			raise f"Missing secret file '{generator}/{filename}'"
-
-		outPath = targetSecretPath(generator, filename)
-		# TODO: is there a better way to do this?
-		outPath = Path(f"{systemRoot}{outPath}")
-		outPath.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
-		inPath.copy(outPath)
+    systemRoot = args["system_root"]
+    if not systemRoot.exists():
+        raise f"Directory '{systemRoot}' does not exist"
+    for line in sys.stdin:
+        if not line:
+            continue
+
+        parts = line.strip().split()
+        if len(parts) != 2:
+            raise f"Malformed input for deployLocal command: {line}"
+
+        [generator, filename] = parts
+        inPath = hostSecretPath(generator, filename)
+        if not inPath.exists():
+            raise f"Missing secret file '{generator}/{filename}'"
+
+        outPath = targetSecretPath(generator, filename)
+        # TODO: is there a better way to do this?
+        outPath = Path(f"{systemRoot}{outPath}")
+        outPath.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
+        inPath.copy(outPath)
 elif args["command"] == "deploy":
-	with tarfile.open("sample.tar.gz", "w|", fileobj=sys.stdout.buffer) as tar:
-		for line in sys.stdin:
-			if not line:
-				continue
+    with tarfile.open("sample.tar.gz", "w|", fileobj=sys.stdout.buffer) as tar:
+        for line in sys.stdin:
+            if not line:
+                continue
 
-			parts = line.strip().split()
-			if len(parts) != 2:
-				raise f"Malformed input for deployLocal command: {line}"
+            parts = line.strip().split()
+            if len(parts) != 2:
+                raise f"Malformed input for deployLocal command: {line}"
 
-			[generator, filename] = parts
-			inPath = hostSecretPath(generator, filename)
-			if not inPath.exists():
-				raise f"Missing secret file '{generator}/{filename}'"
+            [generator, filename] = parts
+            inPath = hostSecretPath(generator, filename)
+            if not inPath.exists():
+                raise f"Missing secret file '{generator}/{filename}'"
 
-			tar.add(inPath, arcname=f"{generator}/{filename}")
+            tar.add(inPath, arcname=f"{generator}/{filename}")
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
index a0c93fb8b8b4..ae902eaae398 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
@@ -72,7 +72,7 @@ in
         # target machine :p
 
         if [[ ! -d "$1" ]]; then
-          echo "System root not found" 1>&2 
+          echo "System root not found" 1>&2
           exit 1
         fi
 
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/__main__.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/__main__.py
index c291ee4be01d..9ae637f13cd5 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/__main__.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/__main__.py
@@ -1,4 +1,4 @@
 from .cli import main
 
 if __name__ == "__main__":
-	main()
+    main()
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/args.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/args.py
index 3186605737ed..30eb89941859 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/args.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/args.py
@@ -6,59 +6,57 @@ from .error import VarsError
 
 @dataclass
 class VarsArgs:
-	file: Optional[Path]
-	flake: Optional[str]
-	json: Optional[str]
-	attr: Optional[str]
-	disable_sandbox: bool
-	dry_run: bool
-	local: Optional[str]  # "deploy" only
-	generators: List[str]  # "generate" only
-	set: Mapping[str, str]  # "generate" only
-	command: str  # gotta figure out how to type this properly
-	verbose: str
-
-	def from_dict(d: Mapping[str, Any]) -> Self:
-		# This one is only in the dict when the "generate" command is used.
-		# I wish we had proper sum types...
-		if "generators" not in d:
-			d["generators"] = []
-		if "local" not in d:
-			d["local"] = None
-
-		setArgDict = dict()
-		if "set" in d:
-			for arg in d["set"]:
-				try:
-					key, value = arg.split(",")
-					if key in setArgDict:
-						raise VarsError(
-							f"Multiple --set arguments received for generator '{key}'"
-						)
-					setArgDict[key] = Path(value)
-				except ValueError:
-					raise VarsError(
-						f"--set expects key=value pairs: '{arg}' given"
-					)
-		d["set"] = setArgDict
-
-		args = VarsArgs(**d)
-
-		configSources = []
-
-		if args.file is not None:
-			configSources.append(args.file)
-		if args.flake is not None:
-			configSources.append(args.flake)
-		if args.json is not None:
-			configSources.append(args.json)
-
-		if len(configSources) != 1:
-			raise VarsError(
-				"Precisely one of the --file, --flake, or --json flags must be provided"
-			)
-
-		if args.attr and not args.file:
-			raise VarsError("--attr is only supported for --file")
-
-		return args
+    file: Optional[Path]
+    flake: Optional[str]
+    json: Optional[str]
+    attr: Optional[str]
+    disable_sandbox: bool
+    dry_run: bool
+    local: Optional[str]  # "deploy" only
+    generators: List[str]  # "generate" only
+    set: Mapping[str, str]  # "generate" only
+    command: str  # gotta figure out how to type this properly
+    verbose: str
+
+    def from_dict(d: Mapping[str, Any]) -> Self:
+        # This one is only in the dict when the "generate" command is used.
+        # I wish we had proper sum types...
+        if "generators" not in d:
+            d["generators"] = []
+        if "local" not in d:
+            d["local"] = None
+
+        setArgDict = dict()
+        if "set" in d:
+            for arg in d["set"]:
+                try:
+                    key, value = arg.split(",")
+                    if key in setArgDict:
+                        raise VarsError(
+                            f"Multiple --set arguments received for generator '{key}'"
+                        )
+                    setArgDict[key] = Path(value)
+                except ValueError:
+                    raise VarsError(f"--set expects key=value pairs: '{arg}' given")
+        d["set"] = setArgDict
+
+        args = VarsArgs(**d)
+
+        configSources = []
+
+        if args.file is not None:
+            configSources.append(args.file)
+        if args.flake is not None:
+            configSources.append(args.flake)
+        if args.json is not None:
+            configSources.append(args.json)
+
+        if len(configSources) != 1:
+            raise VarsError(
+                "Precisely one of the --file, --flake, or --json flags must be provided"
+            )
+
+        if args.attr and not args.file:
+            raise VarsError("--attr is only supported for --file")
+
+        return args
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/cli.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/cli.py
index 7d8b1d24463c..65038bde7304 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/cli.py
@@ -10,126 +10,122 @@ from .deploy import deploy
 
 
 def common_args(parser: argparse.ArgumentParser):
-	parser.add_argument(
-		"-f",
-		"--file",
-		type=Path,
-		default=None,
-		metavar="<file>",
-		help="Path to config.nix",
-	)
-
-	parser.add_argument(
-		"-F",
-		"--flake",
-		type=str,
-		default=None,
-		metavar="<flake-uri#name>",
-		help="Flake-based alternative to --file",
-	)
-
-	parser.add_argument(
-		"-j",
-		"--json",
-		type=str,
-		default=None,
-		metavar="<file>",
-		help="Parse the vars configuration from the given JSON file",
-	)
-
-	parser.add_argument(
-		"-A",
-		"--attr",
-		type=str,
-		metavar="<attr-path>",
-		help="Gets the attribute at the given path",
-	)
-
-	parser.add_argument(
-		"--dry-run",
-		action="store_true",
-		help="Print what would be done without executing",
-	)
-
-	parser.add_argument(
-		"--no-sandbox",
-		action="store_true",
-		dest="disable_sandbox",
-		help="Do not run the generator scripts inside bubblewrap",
-	)
-
-	parser.add_argument(
-		"-v",
-		"--verbose",
-		action="store_true",
-		help="Print all the logs generated by the various scripts",
-	)
+    parser.add_argument(
+        "-f",
+        "--file",
+        type=Path,
+        default=None,
+        metavar="<file>",
+        help="Path to config.nix",
+    )
+
+    parser.add_argument(
+        "-F",
+        "--flake",
+        type=str,
+        default=None,
+        metavar="<flake-uri#name>",
+        help="Flake-based alternative to --file",
+    )
+
+    parser.add_argument(
+        "-j",
+        "--json",
+        type=str,
+        default=None,
+        metavar="<file>",
+        help="Parse the vars configuration from the given JSON file",
+    )
+
+    parser.add_argument(
+        "-A",
+        "--attr",
+        type=str,
+        metavar="<attr-path>",
+        help="Gets the attribute at the given path",
+    )
+
+    parser.add_argument(
+        "--dry-run",
+        action="store_true",
+        help="Print what would be done without executing",
+    )
+
+    parser.add_argument(
+        "--no-sandbox",
+        action="store_true",
+        dest="disable_sandbox",
+        help="Do not run the generator scripts inside bubblewrap",
+    )
+
+    parser.add_argument(
+        "-v",
+        "--verbose",
+        action="store_true",
+        help="Print all the logs generated by the various scripts",
+    )
 
 
 def main() -> None:
-	parser = argparse.ArgumentParser(description="vars-ng-ng CLI")
-
-	# Global arguments
-	subparsers = parser.add_subparsers(
-		title="commands", dest="command", required=True
-	)
-
-	eval_parser = subparsers.add_parser("evaluate")
-
-	common_args(eval_parser)
-	gen_parser = subparsers.add_parser("generate", help="(Re)generate secrets")
-	common_args(gen_parser)
-	gen_parser.add_argument(
-		"-g",
-		"--generator",
-		dest="generators",
-		metavar="<generator>",
-		type=str,
-		default=[],
-		action="append",
-		help="Generator(s) to force the regeneration of.",
-	)
-	gen_parser.add_argument(
-		"-s",
-		"--set",
-		dest="set",
-		metavar="<generator=path>",
-		type=str,
-		default=[],
-		action="append",
-		help="Generator(s) to force the regeneration of.",
-	)
-
-	gc_parser = subparsers.add_parser(
-		"collect-garbage", help="Delete stale secrets"
-	)
-
-	common_args(gc_parser)
-	deploy_parser = subparsers.add_parser("deploy", help="Deploy secrets")
-	common_args(deploy_parser)
-	deploy_parser.add_argument(
-		"-l",
-		"--local",
-		type=str,
-		metavar="<sytem-root>",
-		help="Deploy to a locally attached filesystem",
-	)
-
-	args = parser.parse_args()
-	args = VarsArgs.from_dict(vars(args))
-
-	try:
-		config = evaluate_config(args)
-		if args.command == "evaluate":
-			print(config)
-		elif args.command == "generate":
-			generate_vars(args, config)
-		elif args.command == "collect-garbage":
-			collect_garbage(args, config)
-		elif args.command == "deploy":
-			deploy(args, config)
-		else:
-			raise VarsError(f"Command '{args.command}' is not implemented :(")
-	except VarsError as e:
-		print(str(e), file=sys.stderr)
-		exit(1)
+    parser = argparse.ArgumentParser(description="vars-ng-ng CLI")
+
+    # Global arguments
+    subparsers = parser.add_subparsers(title="commands", dest="command", required=True)
+
+    eval_parser = subparsers.add_parser("evaluate")
+
+    common_args(eval_parser)
+    gen_parser = subparsers.add_parser("generate", help="(Re)generate secrets")
+    common_args(gen_parser)
+    gen_parser.add_argument(
+        "-g",
+        "--generator",
+        dest="generators",
+        metavar="<generator>",
+        type=str,
+        default=[],
+        action="append",
+        help="Generator(s) to force the regeneration of.",
+    )
+    gen_parser.add_argument(
+        "-s",
+        "--set",
+        dest="set",
+        metavar="<generator=path>",
+        type=str,
+        default=[],
+        action="append",
+        help="Generator(s) to force the regeneration of.",
+    )
+
+    gc_parser = subparsers.add_parser("collect-garbage", help="Delete stale secrets")
+
+    common_args(gc_parser)
+    deploy_parser = subparsers.add_parser("deploy", help="Deploy secrets")
+    common_args(deploy_parser)
+    deploy_parser.add_argument(
+        "-l",
+        "--local",
+        type=str,
+        metavar="<sytem-root>",
+        help="Deploy to a locally attached filesystem",
+    )
+
+    args = parser.parse_args()
+    args = VarsArgs.from_dict(vars(args))
+
+    try:
+        config = evaluate_config(args)
+        if args.command == "evaluate":
+            print(config)
+        elif args.command == "generate":
+            generate_vars(args, config)
+        elif args.command == "collect-garbage":
+            collect_garbage(args, config)
+        elif args.command == "deploy":
+            deploy(args, config)
+        else:
+            raise VarsError(f"Command '{args.command}' is not implemented :(")
+    except VarsError as e:
+        print(str(e), file=sys.stderr)
+        exit(1)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
index e9ccb0a0e952..d62c4ea013a6 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
@@ -5,154 +5,152 @@ from .error import VarsError
 
 @dataclass
 class VarsPromptBackend:
-	name: str
-	script: str
+    name: str
+    script: str
 
-	def from_jsom(name: str, json: Any) -> Self:
-		return VarsPromptBackend(name=name, script=json["script"])
+    def from_jsom(name: str, json: Any) -> Self:
+        return VarsPromptBackend(name=name, script=json["script"])
 
 
 @dataclass
 class VarsPrompt:
-	name: str
-	description: str
-	backend: str
-	type: str  # There's probably a way to type this properly..
+    name: str
+    description: str
+    backend: str
+    type: str  # There's probably a way to type this properly..
 
-	def from_jsom(name: str, json: Any) -> Self:
-		return VarsPrompt(
-			name=name,
-			description=json["description"],
-			backend=json["backend"],
-			type=json["type"],
-		)
+    def from_jsom(name: str, json: Any) -> Self:
+        return VarsPrompt(
+            name=name,
+            description=json["description"],
+            backend=json["backend"],
+            type=json["type"],
+        )
 
 
 @dataclass
 class VarsGeneratorBackend:
-	name: str
-	get: Optional[str]
-	set: str
-	exists: str
-	delete: Optional[str]
-	list: Optional[str]
-	fixup: Optional[str]
-	deploy: Optional[str]
-	deployLocal: Optional[str]
-
-	def from_jsom(name: str, json: Any) -> Self:
-		return VarsGeneratorBackend(
-			name=name,
-			get=json["get"],
-			set=json["set"],
-			exists=json["exists"],
-			delete=json.get("delete"),
-			list=json.get("list"),
-			fixup=json.get("fixup"),
-			deploy=json["deploy"],
-			deployLocal=json.get("deployLocal"),
-		)
+    name: str
+    get: Optional[str]
+    set: str
+    exists: str
+    delete: Optional[str]
+    list: Optional[str]
+    fixup: Optional[str]
+    deploy: Optional[str]
+    deployLocal: Optional[str]
+
+    def from_jsom(name: str, json: Any) -> Self:
+        return VarsGeneratorBackend(
+            name=name,
+            get=json["get"],
+            set=json["set"],
+            exists=json["exists"],
+            delete=json.get("delete"),
+            list=json.get("list"),
+            fixup=json.get("fixup"),
+            deploy=json["deploy"],
+            deployLocal=json.get("deployLocal"),
+        )
 
 
 @dataclass
 class VarsFile:
-	name: str
-	deploy: bool
-	secret: bool
+    name: str
+    deploy: bool
+    secret: bool
 
-	def from_jsom(name: str, json: Any) -> Self:
-		return VarsFile(name=name, deploy=json["deploy"], secret=json["secret"])
+    def from_jsom(name: str, json: Any) -> Self:
+        return VarsFile(name=name, deploy=json["deploy"], secret=json["secret"])
 
 
 @dataclass
 class VarsGenerator:
-	name: str
-	backend: str
-	script: str
-	dependencies: List[str]
-	prompts: List[str]
-	files: Mapping[str, VarsFile]
+    name: str
+    backend: str
+    script: str
+    dependencies: List[str]
+    prompts: List[str]
+    files: Mapping[str, VarsFile]
 
-	def from_jsom(name: str, json: Any) -> Self:
-		result = VarsGenerator(
-			name=name,
-			backend=json["backend"],
-			script=json["script"],
-			dependencies=json["dependencies"],
-			prompts=json["prompts"],
-			files={},
-		)
+    def from_jsom(name: str, json: Any) -> Self:
+        result = VarsGenerator(
+            name=name,
+            backend=json["backend"],
+            script=json["script"],
+            dependencies=json["dependencies"],
+            prompts=json["prompts"],
+            files={},
+        )
 
-		for k, v in json["files"].items():
-			result.files[k] = VarsFile.from_jsom(k, v)
+        for k, v in json["files"].items():
+            result.files[k] = VarsFile.from_jsom(k, v)
 
-		return result
+        return result
 
 
 @dataclass
 class VarsConfig:
-	prompts: Mapping[str, VarsPrompt]
-	promptBackends: Mapping[str, VarsPromptBackend]
-
-	generators: Mapping[str, VarsGenerator]
-	generatorBackends: Mapping[str, VarsGeneratorBackend]
-
-	def from_jsom(json: Any) -> Self:
-		result = VarsConfig({}, {}, {}, {})
-
-		for k, v in json["prompts"].items():
-			result.prompts[k] = VarsPrompt.from_jsom(k, v)
-
-		for k, v in json["promptBackends"].items():
-			result.promptBackends[k] = VarsPromptBackend.from_jsom(k, v)
-
-		for k, v in json["generators"].items():
-			result.generators[k] = VarsGenerator.from_jsom(k, v)
-
-		for k, v in json["generatorBackends"].items():
-			result.generatorBackends[k] = VarsGeneratorBackend.from_jsom(k, v)
-
-		referencedPrompts: Set[str] = set()
-		referencedGenerators: Set[str] = set()
-		referencedGeneratorBackends: Set[str] = set()
-		referencedPromptBackends: Set[str] = set()
-
-		for name, gen in result.generators.items():
-			referencedGenerators.update(gen.dependencies)
-			referencedPrompts.update(gen.prompts)
-			referencedGeneratorBackends.add(gen.backend)
-
-		for name, prompt in result.prompts.items():
-			referencedPromptBackends.add(prompt.backend)
-
-		if missingPromptBackends := referencedPromptBackends - set(
-			result.promptBackends.keys()
-		):
-			missingList = ", ".join(sorted(missingPromptBackends))
-			raise VarsError(
-				f"The following prompt backends are referenced but not defined: {missingList}"
-			)
-
-		if missingPrompts := referencedPrompts - set(result.prompts.keys()):
-			missingList = ", ".join(sorted(missingPrompts))
-			raise VarsError(
-				f"The following prompts are referenced but not defined: {missingList}"
-			)
-
-		if missingGeneratorBackends := referencedGeneratorBackends - set(
-			result.generatorBackends.keys()
-		):
-			missingList = ", ".join(sorted(missingGeneratorBackends))
-			raise VarsError(
-				f"The following generator backends are referenced but not defined: {missingList}"
-			)
-
-		if missingGenerators := referencedGenerators - set(
-			result.generators.keys()
-		):
-			missingList = ", ".join(sorted(missingGenerators))
-			raise VarsError(
-				f"The following generators are referenced but not defined: {missingList}"
-			)
-
-		return result
+    prompts: Mapping[str, VarsPrompt]
+    promptBackends: Mapping[str, VarsPromptBackend]
+
+    generators: Mapping[str, VarsGenerator]
+    generatorBackends: Mapping[str, VarsGeneratorBackend]
+
+    def from_jsom(json: Any) -> Self:
+        result = VarsConfig({}, {}, {}, {})
+
+        for k, v in json["prompts"].items():
+            result.prompts[k] = VarsPrompt.from_jsom(k, v)
+
+        for k, v in json["promptBackends"].items():
+            result.promptBackends[k] = VarsPromptBackend.from_jsom(k, v)
+
+        for k, v in json["generators"].items():
+            result.generators[k] = VarsGenerator.from_jsom(k, v)
+
+        for k, v in json["generatorBackends"].items():
+            result.generatorBackends[k] = VarsGeneratorBackend.from_jsom(k, v)
+
+        referencedPrompts: Set[str] = set()
+        referencedGenerators: Set[str] = set()
+        referencedGeneratorBackends: Set[str] = set()
+        referencedPromptBackends: Set[str] = set()
+
+        for name, gen in result.generators.items():
+            referencedGenerators.update(gen.dependencies)
+            referencedPrompts.update(gen.prompts)
+            referencedGeneratorBackends.add(gen.backend)
+
+        for name, prompt in result.prompts.items():
+            referencedPromptBackends.add(prompt.backend)
+
+        if missingPromptBackends := referencedPromptBackends - set(
+            result.promptBackends.keys()
+        ):
+            missingList = ", ".join(sorted(missingPromptBackends))
+            raise VarsError(
+                f"The following prompt backends are referenced but not defined: {missingList}"
+            )
+
+        if missingPrompts := referencedPrompts - set(result.prompts.keys()):
+            missingList = ", ".join(sorted(missingPrompts))
+            raise VarsError(
+                f"The following prompts are referenced but not defined: {missingList}"
+            )
+
+        if missingGeneratorBackends := referencedGeneratorBackends - set(
+            result.generatorBackends.keys()
+        ):
+            missingList = ", ".join(sorted(missingGeneratorBackends))
+            raise VarsError(
+                f"The following generator backends are referenced but not defined: {missingList}"
+            )
+
+        if missingGenerators := referencedGenerators - set(result.generators.keys()):
+            missingList = ", ".join(sorted(missingGenerators))
+            raise VarsError(
+                f"The following generators are referenced but not defined: {missingList}"
+            )
+
+        return result
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py
index b054a37e15b2..bdf441cf1ab2 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py
@@ -5,27 +5,25 @@ from .exec import deploy_secrets
 
 
 def deploy(args: VarsArgs, config: VarsConfig):
-	generate_vars(args, config)
+    generate_vars(args, config)
 
-	print(
-		f"Running deploy scripts for {len(config.generatorBackends)} backends:"
-	)
+    print(f"Running deploy scripts for {len(config.generatorBackends)} backends:")
 
-	for backend in config.generatorBackends.values():
-		files = []
+    for backend in config.generatorBackends.values():
+        files = []
 
-		for generator in config.generators.values():
-			if generator.backend != backend.name:
-				continue
+        for generator in config.generators.values():
+            if generator.backend != backend.name:
+                continue
 
-			for file in generator.files.values():
-				if file.deploy:
-					files.append((generator.name, file.name))
+            for file in generator.files.values():
+                if file.deploy:
+                    files.append((generator.name, file.name))
 
-		if not files:
-			print(f"- Skipping '{backend.name}' (no files to deploy)")
-			continue
+        if not files:
+            print(f"- Skipping '{backend.name}' (no files to deploy)")
+            continue
 
-		print(f"- '{backend.name}' ({len(files)} file(s))")
-		if not args.dry_run:
-			deploy_secrets(args, config, backend, files)
+        print(f"- '{backend.name}' ({len(files)} file(s))")
+        if not args.dry_run:
+            deploy_secrets(args, config, backend, files)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/error.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/error.py
index 0d112df5067a..275a7d4dbe80 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/error.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/error.py
@@ -1,4 +1,4 @@
 class VarsError(Exception):
-	"""Base exception for vars-ng errors."""
+    """Base exception for vars-ng errors."""
 
-	pass
+    pass
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
index 783aef9faa60..32b0d0b21985 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
@@ -10,39 +10,39 @@ jsonify = Path(__file__).parent / "nix" / "jsonify.nix"
 
 
 def evaluate_config(args: VarsArgs) -> VarsConfig:
-	return VarsConfig.from_jsom(evaluate_config_raw(args))
+    return VarsConfig.from_jsom(evaluate_config_raw(args))
 
 
 def evaluate_config_raw(args: VarsArgs) -> Any:
-	if args.json is not None:
-		try:
-			with open(args.json) as f:
-				return json.loads(f.read())
-		except json.decoder.JSONDecodeError as e:
-			raise VarsError(f"Error parsing JSON: {e}")
-	elif args.flake is not None:
-		expr = f"config: import {jsonify} {{ inherit config; }}"
-		# Currently passing --impure since `jsonify` is an absolute path...
-		evalCommand = [args.flake, "--impure", "--apply", expr]
-	elif args.file is not None:
-		expr = f"""
+    if args.json is not None:
+        try:
+            with open(args.json) as f:
+                return json.loads(f.read())
+        except json.decoder.JSONDecodeError as e:
+            raise VarsError(f"Error parsing JSON: {e}")
+    elif args.flake is not None:
+        expr = f"config: import {jsonify} {{ inherit config; }}"
+        # Currently passing --impure since `jsonify` is an absolute path...
+        evalCommand = [args.flake, "--impure", "--apply", expr]
+    elif args.file is not None:
+        expr = f"""
 import {jsonify} {{
-	config = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
+    config = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
 }}
 """
-		evalCommand = ["--impure", "--expr", expr]
-
-	try:
-		if args.verbose:
-			evalCommand.append("--show-trace")
-
-		result = subprocess.run(
-			["nix", "eval", "--json", *evalCommand],
-			capture_output=True,
-			text=True,
-			check=True,
-		)
-
-		return json.loads(result.stdout)
-	except subprocess.CalledProcessError as e:
-		raise VarsError(f"Error evaluating nix expression:\n{e.stderr}")
+        evalCommand = ["--impure", "--expr", expr]
+
+    try:
+        if args.verbose:
+            evalCommand.append("--show-trace")
+
+        result = subprocess.run(
+            ["nix", "eval", "--json", *evalCommand],
+            capture_output=True,
+            text=True,
+            check=True,
+        )
+
+        return json.loads(result.stdout)
+    except subprocess.CalledProcessError as e:
+        raise VarsError(f"Error evaluating nix expression:\n{e.stderr}")
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
index 7e35c381e079..7d1f3fe0cca1 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
@@ -5,11 +5,11 @@ import functools
 from typing import List, Set
 from pathlib import Path
 from .config import (
-	VarsConfig,
-	VarsGeneratorBackend,
-	VarsGenerator,
-	VarsFile,
-	VarsPrompt,
+    VarsConfig,
+    VarsGeneratorBackend,
+    VarsGenerator,
+    VarsFile,
+    VarsPrompt,
 )
 from .error import VarsError
 from .args import VarsArgs
@@ -17,237 +17,237 @@ from .args import VarsArgs
 
 @functools.cache
 def build_binary(path: Path) -> Path:
-	try:
-		result = subprocess.run(
-			["nix-store", "--realise", path],
-			capture_output=True,
-			text=True,
-			check=True,
-		)
+    try:
+        result = subprocess.run(
+            ["nix-store", "--realise", path],
+            capture_output=True,
+            text=True,
+            check=True,
+        )
 
-		return result.stdout.strip()
-	except subprocess.CalledProcessError as e:
-		raise VarsError(f"Error building '{path}':\n{e.stderr}")
+        return result.stdout.strip()
+    except subprocess.CalledProcessError as e:
+        raise VarsError(f"Error building '{path}':\n{e.stderr}")
 
 
 def file_exists(
-	args: VarsArgs,
-	backend: VarsGeneratorBackend,
-	generator: VarsGenerator,
-	file: VarsFile,
+    args: VarsArgs,
+    backend: VarsGeneratorBackend,
+    generator: VarsGenerator,
+    file: VarsFile,
 ) -> bool:
-	binary = build_binary(backend.exists)
-	result = subprocess.run(
-		[binary, generator.name, file.name],
-		capture_output=not args.verbose,
-		text=True,
-	)
+    binary = build_binary(backend.exists)
+    result = subprocess.run(
+        [binary, generator.name, file.name],
+        capture_output=not args.verbose,
+        text=True,
+    )
 
-	if result.returncode == 42:
-		return False
+    if result.returncode == 42:
+        return False
 
-	try:
-		result.check_returncode()
-		return True
-	except subprocess.CalledProcessError as e:
-		raise VarsError(
-			f"Error running the '{backend.name}/exists' script for '{generator.name}/{file.name}' [Exit code: {e.returncode}]:\n{e.stderr}"
-		)
+    try:
+        result.check_returncode()
+        return True
+    except subprocess.CalledProcessError as e:
+        raise VarsError(
+            f"Error running the '{backend.name}/exists' script for '{generator.name}/{file.name}' [Exit code: {e.returncode}]:\n{e.stderr}"
+        )
 
 
 def get_secret(
-	args: VarsArgs,
-	config: VarsConfig,
-	generator: VarsGenerator,
-	file: VarsFile,
-	out: Path,
+    args: VarsArgs,
+    config: VarsConfig,
+    generator: VarsGenerator,
+    file: VarsFile,
+    out: Path,
 ):
-	backend = config.generatorBackends[generator.backend]
-	if backend.get is None:
-		raise VarsError(
-			f"Backend '{backend.name}' has no 'get' script, yet the generator ''{generator.name}' requires one"
-		)
-
-	binary = build_binary(backend.get)
-	try:
-		env = os.environ.copy()
-		env["out"] = out
-		subprocess.run(
-			[binary, generator.name, file.name],
-			capture_output=not args.verbose,
-			text=True,
-			check=True,
-			env=env,
-		)
-	except subprocess.CalledProcessError as e:
-		raise VarsError(
-			f"Error getting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
-		)
+    backend = config.generatorBackends[generator.backend]
+    if backend.get is None:
+        raise VarsError(
+            f"Backend '{backend.name}' has no 'get' script, yet the generator ''{generator.name}' requires one"
+        )
+
+    binary = build_binary(backend.get)
+    try:
+        env = os.environ.copy()
+        env["out"] = out
+        subprocess.run(
+            [binary, generator.name, file.name],
+            capture_output=not args.verbose,
+            text=True,
+            check=True,
+            env=env,
+        )
+    except subprocess.CalledProcessError as e:
+        raise VarsError(
+            f"Error getting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
+        )
 
 
 def set_secret(
-	args: VarsArgs,
-	config: VarsConfig,
-	generator: VarsGenerator,
-	file: VarsFile,
-	at: Path,
+    args: VarsArgs,
+    config: VarsConfig,
+    generator: VarsGenerator,
+    file: VarsFile,
+    at: Path,
 ):
-	backend = config.generatorBackends[generator.backend]
-	binary = build_binary(backend.set)
-	try:
-		env = os.environ.copy()
-		env["in"] = at
-		subprocess.run(
-			[binary, generator.name, file.name],
-			capture_output=not args.verbose,
-			text=True,
-			check=True,
-			env=env,
-		)
-	except subprocess.CalledProcessError as e:
-		raise VarsError(
-			f"Error setting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
-		)
+    backend = config.generatorBackends[generator.backend]
+    binary = build_binary(backend.set)
+    try:
+        env = os.environ.copy()
+        env["in"] = at
+        subprocess.run(
+            [binary, generator.name, file.name],
+            capture_output=not args.verbose,
+            text=True,
+            check=True,
+            env=env,
+        )
+    except subprocess.CalledProcessError as e:
+        raise VarsError(
+            f"Error setting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
+        )
 
 
 # NOTE: we take strings here instead of proper VarsBackend/VarsFile object since
 # the secrets to be deleted might no longer exist in the configuration (e.g.
 # while garbage collecting).
 def delete_secret(
-	args: VarsArgs,
-	config: VarsConfig,
-	backend: VarsGeneratorBackend,
-	gen_name: str,
-	file_name: str,
+    args: VarsArgs,
+    config: VarsConfig,
+    backend: VarsGeneratorBackend,
+    gen_name: str,
+    file_name: str,
 ):
-	binary = build_binary(backend.delete)
-	try:
-		subprocess.run(
-			[binary, gen_name, file_name],
-			capture_output=not args.verbose,
-			text=True,
-			check=True,
-		)
-	except subprocess.CalledProcessError as e:
-		raise VarsError(
-			f"Error deleting secret '{gen_name}/{file_name}' via the '{backend.name}' backend:\n{e.stderr}"
-		)
+    binary = build_binary(backend.delete)
+    try:
+        subprocess.run(
+            [binary, gen_name, file_name],
+            capture_output=not args.verbose,
+            text=True,
+            check=True,
+        )
+    except subprocess.CalledProcessError as e:
+        raise VarsError(
+            f"Error deleting secret '{gen_name}/{file_name}' via the '{backend.name}' backend:\n{e.stderr}"
+        )
 
 
 def list_secrets(
-	config: VarsConfig, backend: VarsGeneratorBackend
+    config: VarsConfig, backend: VarsGeneratorBackend
 ) -> Set[tuple[str, str]]:
-	binary = build_binary(backend.list)
-	try:
-		pairs = set()
-		result = subprocess.run(
-			[binary],
-			capture_output=True,
-			text=True,
-			check=True,
-		)
-
-		for line in result.stdout.strip().split("\n"):
-			if not line:
-				continue
-
-			parts = line.strip().split()
-			if len(parts) == 2:
-				pairs.add((parts[0], parts[1]))
-			else:
-				raise VarsError(
-					f"Malformed output for list script in backend '{backend.name}': {line}"
-				)
-
-		return pairs
-	except subprocess.CalledProcessError as e:
-		raise VarsError(
-			f"Error listing secrets for the '{backend.name}' backend:\n{e.stderr}"
-		)
+    binary = build_binary(backend.list)
+    try:
+        pairs = set()
+        result = subprocess.run(
+            [binary],
+            capture_output=True,
+            text=True,
+            check=True,
+        )
+
+        for line in result.stdout.strip().split("\n"):
+            if not line:
+                continue
+
+            parts = line.strip().split()
+            if len(parts) == 2:
+                pairs.add((parts[0], parts[1]))
+            else:
+                raise VarsError(
+                    f"Malformed output for list script in backend '{backend.name}': {line}"
+                )
+
+        return pairs
+    except subprocess.CalledProcessError as e:
+        raise VarsError(
+            f"Error listing secrets for the '{backend.name}' backend:\n{e.stderr}"
+        )
 
 
 def fixup_secret(
-	args: VarsArgs,
-	config: VarsConfig,
-	generator: VarsGenerator,
-	file: VarsFile,
+    args: VarsArgs,
+    config: VarsConfig,
+    generator: VarsGenerator,
+    file: VarsFile,
 ):
-	backend = config.generatorBackends[generator.backend]
-	binary = build_binary(backend.fixup)
-	try:
-		subprocess.run(
-			[binary, generator.name, file.name],
-			capture_output=not args.verbose,
-			text=True,
-			check=True,
-		)
-	except subprocess.CalledProcessError as e:
-		raise VarsError(
-			f"Error running fixup script for secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
-		)
+    backend = config.generatorBackends[generator.backend]
+    binary = build_binary(backend.fixup)
+    try:
+        subprocess.run(
+            [binary, generator.name, file.name],
+            capture_output=not args.verbose,
+            text=True,
+            check=True,
+        )
+    except subprocess.CalledProcessError as e:
+        raise VarsError(
+            f"Error running fixup script for secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
+        )
 
 
 def deploy_secrets(
-	args: VarsArgs,
-	config: VarsConfig,
-	backend: VarsGeneratorBackend,
-	files: List[tuple[str, str]],
+    args: VarsArgs,
+    config: VarsConfig,
+    backend: VarsGeneratorBackend,
+    files: List[tuple[str, str]],
 ):
-	inputLines = []
-	for generator, filename in files:
-		inputLines.append(f"{generator} {filename}")
-
-	local = args.local is not None
-	script = backend.deployLocal if local else backend.deploy
-	if script is None:
-		scriptName = "deployLocal" if local else "deploy"
-		raise VarsError(
-			f"Backend '{backend.name}' has no '{scriptName}' script, yet the generator ''{generator.name}' requires one"
-		)
-
-	binary = build_binary(script)
-	try:
-		subprocess.run(
-			[binary, args.local] if local else [binary],
-			input="\n".join(inputLines),
-			capture_output=not args.verbose,
-			text=True,
-			check=True,
-		)
-	except subprocess.CalledProcessError as e:
-		raise VarsError(
-			f"Error running deploy via the '{backend.name}' backend:\n{e.stderr}"
-		)
+    inputLines = []
+    for generator, filename in files:
+        inputLines.append(f"{generator} {filename}")
+
+    local = args.local is not None
+    script = backend.deployLocal if local else backend.deploy
+    if script is None:
+        scriptName = "deployLocal" if local else "deploy"
+        raise VarsError(
+            f"Backend '{backend.name}' has no '{scriptName}' script, yet the generator ''{generator.name}' requires one"
+        )
+
+    binary = build_binary(script)
+    try:
+        subprocess.run(
+            [binary, args.local] if local else [binary],
+            input="\n".join(inputLines),
+            capture_output=not args.verbose,
+            text=True,
+            check=True,
+        )
+    except subprocess.CalledProcessError as e:
+        raise VarsError(
+            f"Error running deploy via the '{backend.name}' backend:\n{e.stderr}"
+        )
 
 
 def run_prompt(config: VarsConfig, prompt: VarsPrompt, out: Path):
-	backend = config.promptBackends[prompt.backend]
-	binary = build_binary(backend.script)
-	try:
-		env = os.environ.copy()
-		env["out"] = out
-		subprocess.run(
-			[binary, prompt.type, prompt.description],
-			env=env,
-			check=True,
-		)
-	except subprocess.CalledProcessError as e:
-		print()
-		raise VarsError(
-			f"Error running prompt '{prompt.name}' via the '{backend.name}' backend:\n{e.stderr}"
-		)
+    backend = config.promptBackends[prompt.backend]
+    binary = build_binary(backend.script)
+    try:
+        env = os.environ.copy()
+        env["out"] = out
+        subprocess.run(
+            [binary, prompt.type, prompt.description],
+            env=env,
+            check=True,
+        )
+    except subprocess.CalledProcessError as e:
+        print()
+        raise VarsError(
+            f"Error running prompt '{prompt.name}' via the '{backend.name}' backend:\n{e.stderr}"
+        )
 
 
 def execution_order(config: VarsConfig) -> List[str]:
-	ts = graphlib.TopologicalSorter()
+    ts = graphlib.TopologicalSorter()
 
-	for name, gen in config.generators.items():
-		ts.add(name, *gen.dependencies)
+    for name, gen in config.generators.items():
+        ts.add(name, *gen.dependencies)
 
-	try:
-		return list(ts.static_order())
-	except Exception as e:
-		raise VarsError(f"Dependency cycle detected in configuration:\n{e}")
+    try:
+        return list(ts.static_order())
+    except Exception as e:
+        raise VarsError(f"Dependency cycle detected in configuration:\n{e}")
 
 
 # Returns a sublist of execution_order which only contains the generators
@@ -256,53 +256,53 @@ def execution_order(config: VarsConfig) -> List[str]:
 # Optionally accepts a list of generators that must forcefully be included in
 # the returned list.
 def rebuild_order(
-	args: VarsArgs,
-	config: VarsConfig,
-	regenerate: List[str],
+    args: VarsArgs,
+    config: VarsConfig,
+    regenerate: List[str],
 ) -> List[str]:
-	order = []
-
-	print("Rebuild order:")
-	for item in execution_order(config):
-		generator = config.generators[item]
-
-		if item in regenerate:
-			print(f"- '{item}' (forced)")
-			order.append(item)
-			continue
-
-		for dep in generator.dependencies:
-			if dep in order:
-				print(f"- '{item}' (dependency '{dep}' has changed)")
-				order.append(item)
-				break
-		else:
-			for file in generator.files.values():
-				backend = config.generatorBackends[generator.backend]
-				if not file_exists(args, backend, generator, file):
-					print(f"- '{item}' (file '{file.name}' is missing)")
-					order.append(item)
-					break
-			else:
-				print(f"- Skipping '{item}'")
-
-	return order
+    order = []
+
+    print("Rebuild order:")
+    for item in execution_order(config):
+        generator = config.generators[item]
+
+        if item in regenerate:
+            print(f"- '{item}' (forced)")
+            order.append(item)
+            continue
+
+        for dep in generator.dependencies:
+            if dep in order:
+                print(f"- '{item}' (dependency '{dep}' has changed)")
+                order.append(item)
+                break
+        else:
+            for file in generator.files.values():
+                backend = config.generatorBackends[generator.backend]
+                if not file_exists(args, backend, generator, file):
+                    print(f"- '{item}' (file '{file.name}' is missing)")
+                    order.append(item)
+                    break
+            else:
+                print(f"- Skipping '{item}'")
+
+    return order
 
 
 def fixup_all(args: VarsArgs, config: VarsConfig):
-	print("Running fixup scripts:")
-	if args.dry_run:
-		return
-
-	order = execution_order(config)
-	for gen_name in order:
-		generator = config.generators[gen_name]
-
-		if config.generatorBackends[generator.backend].fixup:
-			print(f"- '{gen_name}' ({len(generator.files)} file(s))")
-		else:
-			print(f"- Skipping '{gen_name}' (no fixup script)")
-			continue
-
-		for file in generator.files.values():
-			fixup_secret(args, config, generator, file)
+    print("Running fixup scripts:")
+    if args.dry_run:
+        return
+
+    order = execution_order(config)
+    for gen_name in order:
+        generator = config.generators[gen_name]
+
+        if config.generatorBackends[generator.backend].fixup:
+            print(f"- '{gen_name}' ({len(generator.files)} file(s))")
+        else:
+            print(f"- Skipping '{gen_name}' (no fixup script)")
+            continue
+
+        for file in generator.files.values():
+            fixup_secret(args, config, generator, file)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/gc.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/gc.py
index 9f007e7fbe87..cf889779d573 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/gc.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/gc.py
@@ -4,31 +4,29 @@ from .exec import list_secrets, delete_secret, fixup_all
 
 
 def collect_garbage(args: VarsArgs, config: VarsConfig):
-	for backend in config.generatorBackends.values():
-		if not backend.list or not backend.delete:
-			print(
-				f"Skipping '{backend.name}': missing 'list' or 'delete' script"
-			)
+    for backend in config.generatorBackends.values():
+        if not backend.list or not backend.delete:
+            print(f"Skipping '{backend.name}': missing 'list' or 'delete' script")
 
-			continue
+            continue
 
-		secrets = list_secrets(config, backend)
-		specified = set()
-		for generator in config.generators.values():
-			for file in generator.files.values():
-				specified.add((generator.name, file.name))
+        secrets = list_secrets(config, backend)
+        specified = set()
+        for generator in config.generators.values():
+            for file in generator.files.values():
+                specified.add((generator.name, file.name))
 
-		unspecified = secrets - specified
-		if not unspecified:
-			print(f"Skipping '{backend.name}': nothing to collect")
-			continue
+        unspecified = secrets - specified
+        if not unspecified:
+            print(f"Skipping '{backend.name}': nothing to collect")
+            continue
 
-		print(f"Backend '{backend.name}':")
-		for gen_name, file_name in sorted(unspecified):
-			if args.dry_run:
-				print(f"- Would delete '{gen_name}/{file_name}'")
-			else:
-				print(f"- Deleting '{gen_name}/{file_name}'")
-				delete_secret(args, file, backend, gen_name, file_name)
+        print(f"Backend '{backend.name}':")
+        for gen_name, file_name in sorted(unspecified):
+            if args.dry_run:
+                print(f"- Would delete '{gen_name}/{file_name}'")
+            else:
+                print(f"- Deleting '{gen_name}/{file_name}'")
+                delete_secret(args, file, backend, gen_name, file_name)
 
-	fixup_all(args, config)
+    fixup_all(args, config)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/generate.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/generate.py
index b13514b7bc09..063ff3b7bcc3 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/generate.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/generate.py
@@ -5,151 +5,147 @@ from pathlib import Path
 from .args import VarsArgs
 from .config import VarsConfig
 from .exec import (
-	rebuild_order,
-	build_binary,
-	get_secret,
-	set_secret,
-	fixup_all,
-	run_prompt,
+    rebuild_order,
+    build_binary,
+    get_secret,
+    set_secret,
+    fixup_all,
+    run_prompt,
 )
 from .error import VarsError
 
 
 def generate_vars(args: VarsArgs, config: VarsConfig):
-	order = rebuild_order(args, config, args.generators)
-
-	for gen_name in args.generators:
-		if gen_name not in config.generators:
-			raise VarsError(f"Invalid generator '{gen_name}'")
-
-	# NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
-	# single temporary directory is not a concern.
-	with tempfile.TemporaryDirectory() as temp:
-		temp = Path(temp)
-
-		print("Evaluating prompts:")
-
-		prompt_dir = temp / "prompts"
-		os.makedirs(prompt_dir)
-
-		for prompt in config.prompts.values():
-			required_by = []
-			for gen_name in order:
-				generator = config.generators[gen_name]
-				if prompt.name in generator.prompts:
-					required_by.append(gen_name)
-
-			if required_by:
-				requirements = ", ".join(f"'{r}'" for r in required_by)
-				print(f"- '{prompt.name}' (required by {requirements})")
-
-				if not args.dry_run:
-					run_prompt(config, prompt, prompt_dir / prompt.name)
-			else:
-				print(f"- Skipping '{prompt.name}'")
-
-		for entry in order:
-			in_dir = temp / "generators" / entry / "in"
-			os.makedirs(in_dir)
-
-			out_dir = temp / "generators" / entry / "out"
-			os.makedirs(out_dir)
-
-			prompt_in_dir = temp / "generators" / entry / "prompts"
-			os.makedirs(prompt_in_dir)
-
-			generator = config.generators[entry]
-			binary = build_binary(generator.script)
-
-			print(f"Generating '{entry}'")
-			if args.dry_run:
-				continue
-
-			for name in generator.prompts:
-				(prompt_dir / name).copy(prompt_in_dir / name)
-
-			for dep_name in generator.dependencies:
-				dep = config.generators[dep_name]
-				os.makedirs(in_dir / dep_name)
-				for file in dep.files.values():
-					try:
-						get_secret(
-							args,
-							config,
-							dep,
-							file,
-							in_dir / dep_name / file.name,
-						)
-					except subprocess.CalledProcessError as e:
-						raise VarsError(
-							f"Error getting '{entry}/{file.name}': {e.stderr}"
-						)
-
-			try:
-				env = os.environ.copy()
-				env["in"] = in_dir
-				env["out"] = out_dir
-
-				if args.disable_sandbox:
-					subprocess.run(
-						[binary],
-						env=env,
-						capture_output=not args.verbose,
-						check=True,
-						text=True,
-					)
-				else:
-					subprocess.run(
-						[
-							"bwrap",
-							"--unshare-all",
-							"--ro-bind",
-							"/nix/store",
-							"/nix/store",
-							"--ro-bind",
-							"/bin",
-							"/bin",
-							"--ro-bind",
-							"/usr/bin",
-							"/usr/bin",
-							"--ro-bind",
-							in_dir,
-							in_dir,
-							"--ro-bind",
-							prompt_in_dir,
-							prompt_in_dir,
-							"--bind",
-							out_dir,
-							out_dir,
-							"--clearenv",
-							"--setenv",
-							"in",
-							in_dir,
-							"--setenv",
-							"out",
-							out_dir,
-							"--setenv",
-							"prompts",
-							prompt_in_dir,
-							binary,
-						],
-						capture_output=not args.verbose,
-						check=True,
-						text=True,
-					)
-			except subprocess.CalledProcessError as e:
-				raise VarsError(f"Error generating '{entry}': {e.stderr}")
-
-			for file in generator.files.values():
-				try:
-					set_secret(
-						args, config, generator, file, out_dir / file.name
-					)
-				except subprocess.CalledProcessError as e:
-					raise VarsError(
-						f"Error setting '{entry}/{file.name}': {e.stderr}"
-					)
-
-	print(f"Successfully (re)run {len(order)} generator(s).")
-
-	fixup_all(args, config)
+    order = rebuild_order(args, config, args.generators)
+
+    for gen_name in args.generators:
+        if gen_name not in config.generators:
+            raise VarsError(f"Invalid generator '{gen_name}'")
+
+    # NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
+    # single temporary directory is not a concern.
+    with tempfile.TemporaryDirectory() as temp:
+        temp = Path(temp)
+
+        print("Evaluating prompts:")
+
+        prompt_dir = temp / "prompts"
+        os.makedirs(prompt_dir)
+
+        for prompt in config.prompts.values():
+            required_by = []
+            for gen_name in order:
+                generator = config.generators[gen_name]
+                if prompt.name in generator.prompts:
+                    required_by.append(gen_name)
+
+            if required_by:
+                requirements = ", ".join(f"'{r}'" for r in required_by)
+                print(f"- '{prompt.name}' (required by {requirements})")
+
+                if not args.dry_run:
+                    run_prompt(config, prompt, prompt_dir / prompt.name)
+            else:
+                print(f"- Skipping '{prompt.name}'")
+
+        for entry in order:
+            in_dir = temp / "generators" / entry / "in"
+            os.makedirs(in_dir)
+
+            out_dir = temp / "generators" / entry / "out"
+            os.makedirs(out_dir)
+
+            prompt_in_dir = temp / "generators" / entry / "prompts"
+            os.makedirs(prompt_in_dir)
+
+            generator = config.generators[entry]
+            binary = build_binary(generator.script)
+
+            print(f"Generating '{entry}'")
+            if args.dry_run:
+                continue
+
+            for name in generator.prompts:
+                (prompt_dir / name).copy(prompt_in_dir / name)
+
+            for dep_name in generator.dependencies:
+                dep = config.generators[dep_name]
+                os.makedirs(in_dir / dep_name)
+                for file in dep.files.values():
+                    try:
+                        get_secret(
+                            args,
+                            config,
+                            dep,
+                            file,
+                            in_dir / dep_name / file.name,
+                        )
+                    except subprocess.CalledProcessError as e:
+                        raise VarsError(
+                            f"Error getting '{entry}/{file.name}': {e.stderr}"
+                        )
+
+            try:
+                env = os.environ.copy()
+                env["in"] = in_dir
+                env["out"] = out_dir
+
+                if args.disable_sandbox:
+                    subprocess.run(
+                        [binary],
+                        env=env,
+                        capture_output=not args.verbose,
+                        check=True,
+                        text=True,
+                    )
+                else:
+                    subprocess.run(
+                        [
+                            "bwrap",
+                            "--unshare-all",
+                            "--ro-bind",
+                            "/nix/store",
+                            "/nix/store",
+                            "--ro-bind",
+                            "/bin",
+                            "/bin",
+                            "--ro-bind",
+                            "/usr/bin",
+                            "/usr/bin",
+                            "--ro-bind",
+                            in_dir,
+                            in_dir,
+                            "--ro-bind",
+                            prompt_in_dir,
+                            prompt_in_dir,
+                            "--bind",
+                            out_dir,
+                            out_dir,
+                            "--clearenv",
+                            "--setenv",
+                            "in",
+                            in_dir,
+                            "--setenv",
+                            "out",
+                            out_dir,
+                            "--setenv",
+                            "prompts",
+                            prompt_in_dir,
+                            binary,
+                        ],
+                        capture_output=not args.verbose,
+                        check=True,
+                        text=True,
+                    )
+            except subprocess.CalledProcessError as e:
+                raise VarsError(f"Error generating '{entry}': {e.stderr}")
+
+            for file in generator.files.values():
+                try:
+                    set_secret(args, config, generator, file, out_dir / file.name)
+                except subprocess.CalledProcessError as e:
+                    raise VarsError(f"Error setting '{entry}/{file.name}': {e.stderr}")
+
+    print(f"Successfully (re)run {len(order)} generator(s).")
+
+    fixup_all(args, config)
