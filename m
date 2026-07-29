From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] nixos-vars: make `fixup` a batch operation
Date: Wed, 29 Jul 2026 18:52:23 +0000
Message-ID: <547171.patch.93de1e10ea4f@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/93de1e10ea4fe1793a52d07abbeddc660f44087d
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/vars.nix               |  22 ++--
 pkgs/by-name/ni/nixos-vars/README.md          |   2 +-
 .../nixos-vars/example/config/backend-age.py  | 124 +++++++++---------
 .../ni/nixos-vars/src/nix_vars/config.py      |  14 ++
 .../ni/nixos-vars/src/nix_vars/deploy.py      |  10 +-
 .../ni/nixos-vars/src/nix_vars/exec.py        |  37 +++---
 6 files changed, 110 insertions(+), 99 deletions(-)

diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
index 0369c641f2f8..f8702e3a3fe1 100644
--- a/nixos/modules/security/vars.nix
+++ b/nixos/modules/security/vars.nix
@@ -69,23 +69,25 @@ let
 
         fixup = nullableDelayedPackage ''
           This script will be run on every invocation of the CLI's generator
-          command. Given $1=gen_name and $2=file_name, the script performs any
-          necessary updates to the secrets' files (e.g. rekeying encrypted
-          secrets). This script can perform side effects, but must be
-          idempotent.
+          command. Given $1=file_list in the same format used by `list`, the
+          script performs any necessary updates to the secrets' files (e.g.
+          rekeying encrypted secrets). This script can perform side effects,
+          but must be idempotent.
         '';
 
         deploy = nullableDelayedPackage ''
-          Deploys every available file to the given machine. Any additional
-          information required by the deploy script can be provided by the user
-          through environment variables.
+          Deploys every available file to the given machine. The list of files
+          to deploy is provided as $1 in the same format used by `list`. Any
+          additional information required by the deploy script can be provided
+          by the user through environment variables.
         '';
 
         deployLocal = nullableDelayedPackage ''
           Deploys every available file to the machine with system root mounted
-          at $1=system_root. This is useful for fresh installs from
-          environments live live CDs, where the target system is not yet up and
-          running (even if nixos-install has successfully completed).
+          at $1=system_root. The list of files to deploy is provided as $2 in
+          the same format used by `list`. This is useful for fresh installs
+          from environments live live CDs, where the target system is not yet
+          up and running (even if nixos-install has successfully completed).
         '';
 
         fileModule = lib.mkOption {
diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
index e897140125fb..6bccda707dc4 100644
--- a/pkgs/by-name/ni/nixos-vars/README.md
+++ b/pkgs/by-name/ni/nixos-vars/README.md
@@ -220,7 +220,7 @@ These operations are not difficult to implement for in the easy case of managing
 
 ### Performing automatic updates
 
-Backends might need to perform maintenance work on the secret files on disk. Think re-keying when using `age` keys and a new recipient is added, or perhaps rotating API keys when storing the secrets remotely. A backend can provide a `fixup` script, which will be run after each `generate` command (even if the generator & file in question has not changed this run!). Said script will be given, as you might've guessed, a generator name and a file name as arguments.
+Backends might need to perform maintenance work on the secret files on disk. Think re-keying when using `age` keys and a new recipient is added, or perhaps rotating API keys when storing the secrets remotely. A backend can provide a `fixup` script, which will be run after each `generate` command (even if the generator & file in question has not changed this run!). Said script can perform side effects, yet must remain idempotent. The script is expected to perform the necessary updates to every file within a single invocation, and is given a list of files to act on as argument, in the same format as the output of the `list` script.
 
 ### Deployment
 
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
index 832bc7efef10..cd1843e43839 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.py
@@ -31,8 +31,7 @@ delete_parser.add_argument("generator")
 delete_parser.add_argument("filename")
 
 fixup_parser = subparsers.add_parser("fixup")
-fixup_parser.add_argument("generator")
-fixup_parser.add_argument("filename")
+fixup_parser.add_argument("filelist")
 
 deploy_local_parser = subparsers.add_parser("deploy-local")
 deploy_local_parser.add_argument("system_root", type=Path)
@@ -44,28 +43,28 @@ args = vars(parser.parse_args())
 with open(args["config"]) as f:
     config = json.loads(f.read())
 
-hostDirectory = Path(config["hostDirectory"])
-targetDirectory = Path(config["targetDirectory"])
+host_directory = Path(config["hostDirectory"])
+target_directory = Path(config["targetDirectory"])
 
 
-def hostSecretPath(generator, filename):
-    return hostDirectory / "generators" / generator / "files" / filename
+def host_secret_path(generator, filename):
+    return host_directory / "generators" / generator / "files" / filename
 
 
-def targetSecretPath(generator, filename):
-    return targetDirectory / generator / filename
+def target_secret_path(generator, filename):
+    return target_directory / generator / filename
 
 
-def listHostSecrets():
+def list_host_secrets():
     out = []
-    if hostDirectory.exists():
-        for generator in hostDirectory.iterdir():
+    if host_directory.exists():
+        for generator in host_directory.iterdir():
             for file in (generator / "files").iterdir():
                 out.append((generator.name, file.name))
     return out
 
 
-def getSecret(generator, file, outPath):
+def get_secret(generator, file, out_path):
     identity = config["generators"][generator]["identity"]["host"]
     command = [
         "age",
@@ -73,80 +72,79 @@ def getSecret(generator, file, outPath):
         "--identity",
         identity,
         "--output",
-        outPath,
-        hostSecretPath(generator, file),
+        out_path,
+        host_secret_path(generator, file),
     ]
 
     subprocess.run(command, check=True)
 
 
-def setSecret(generator, filename, inPath):
-    outPath = hostSecretPath(generator, filename)
-    outPath.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
+def set_secret(generator, filename, in_path):
+    out_path = host_secret_path(generator, filename)
+    out_path.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
 
-    command = ["age", "--encrypt", "--output", outPath]
-    for publicKey in config["generators"][generator]["publicKeys"]:
-        command += ["--recipient", publicKey]
-    command += [inPath]
+    command = ["age", "--encrypt", "--output", out_path]
+    for pub_key in config["generators"][generator]["publicKeys"]:
+        command += ["--recipient", pub_key]
+    command += [in_path]
 
     subprocess.run(command, check=True)
 
 
+def parse_file_list(lines):
+    pairs = []
+    for line in lines:
+        if not line:
+            continue
+
+        parts = line.strip().split()
+        if len(parts) != 2:
+            raise Exception(f"Malformed file list line: {line}")
+
+        [generator, filename] = parts
+        pairs.append((generator, filename))
+
+    return pairs
+
+
 if args["command"] == "get":
     generator = args["generator"]
-    getSecret(generator, args["filename"], os.environ["out"])
+    get_secret(generator, args["filename"], os.environ["out"])
 elif args["command"] == "set":
-    setSecret(args["generator"], args["filename"], os.environ["in"])
+    set_secret(args["generator"], args["filename"], os.environ["in"])
 elif args["command"] == "exists":
-    if not hostSecretPath(args["generator"], args["filename"]).exists():
+    if not host_secret_path(args["generator"], args["filename"]).exists():
         sys.exit(42)
 elif args["command"] == "list":
-    for generator, filename in listHostSecrets():
+    for generator, filename in list_host_secrets():
         print(f"{generator} {filename}")
 elif args["command"] == "delete":
-    hostSecretPath(args["generator"], args["filename"]).unlink(missing_ok=True)
+    host_secret_path(args["generator"], args["filename"]).unlink(missing_ok=True)
 elif args["command"] == "fixup":
     with tempfile.NamedTemporaryFile() as fp:
         fp = Path(fp.name)
-        generator = args["generator"]
-        filename = args["filename"]
-        getSecret(generator, filename, fp)
-        setSecret(generator, filename, fp)
+        for generator, filename in parse_file_list(args["filelist"].split("\n")):
+            get_secret(generator, filename, fp)
+            set_secret(generator, filename, fp)
 elif args["command"] == "deploy-local":
-    systemRoot = args["system_root"]
-    if not systemRoot.exists():
-        raise f"Directory '{systemRoot}' does not exist"
-    for line in sys.stdin:
-        if not line:
-            continue
-
-        parts = line.strip().split()
-        if len(parts) != 2:
-            raise f"Malformed input for deployLocal command: {line}"
-
-        [generator, filename] = parts
-        inPath = hostSecretPath(generator, filename)
-        if not inPath.exists():
-            raise f"Missing secret file '{generator}/{filename}'"
-
-        outPath = targetSecretPath(generator, filename)
+    sys_root = args["system_root"]
+    if not sys_root.exists():
+        raise Exception(f"Directory '{sys_root}' does not exist")
+    for generator, filename in parse_file_list(sys.stdin):
+        in_path = host_secret_path(generator, filename)
+        if not in_path.exists():
+            raise Exception(f"Missing secret file '{generator}/{filename}'")
+
+        out_path = target_secret_path(generator, filename)
         # TODO: is there a better way to do this?
-        outPath = Path(f"{systemRoot}{outPath}")
-        outPath.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
-        inPath.copy(outPath)
+        out_path = Path(f"{sys_root}{out_path}")
+        out_path.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
+        in_path.copy(out_path)
 elif args["command"] == "deploy":
     with tarfile.open("sample.tar.gz", "w|", fileobj=sys.stdout.buffer) as tar:
-        for line in sys.stdin:
-            if not line:
-                continue
-
-            parts = line.strip().split()
-            if len(parts) != 2:
-                raise f"Malformed input for deployLocal command: {line}"
-
-            [generator, filename] = parts
-            inPath = hostSecretPath(generator, filename)
-            if not inPath.exists():
-                raise f"Missing secret file '{generator}/{filename}'"
+        for generator, filename in parse_file_list(sys.stdin):
+            in_path = host_secret_path(generator, filename)
+            if not in_path.exists():
+                raise Exception(f"Missing secret file '{generator}/{filename}'")
 
-            tar.add(inPath, arcname=f"{generator}/{filename}")
+            tar.add(in_path, arcname=f"{generator}/{filename}")
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
index 2dd96599211c..ae58ae9f1565 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
@@ -156,3 +156,17 @@ class VarsConfig:
             )
 
         return result
+
+    def files_for_backend(
+        self: Self, backend: VarsGeneratorBackend
+    ) -> List[tuple[str, str]]:
+        files = []
+        for generator in self.generators.values():
+            if generator.backend != backend.name:
+                continue
+
+            for file in generator.files.values():
+                if file.deploy:
+                    files.append((generator.name, file.name))
+
+        return files
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py
index bdf441cf1ab2..b66e15ed4763 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py
@@ -10,15 +10,7 @@ def deploy(args: VarsArgs, config: VarsConfig):
     print(f"Running deploy scripts for {len(config.generatorBackends)} backends:")
 
     for backend in config.generatorBackends.values():
-        files = []
-
-        for generator in config.generators.values():
-            if generator.backend != backend.name:
-                continue
-
-            for file in generator.files.values():
-                if file.deploy:
-                    files.append((generator.name, file.name))
+        files = config.files_for_backend(backend)
 
         if not files:
             print(f"- Skipping '{backend.name}' (no files to deploy)")
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
index de7764908780..213a403a43f6 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
@@ -166,24 +166,27 @@ def list_secrets(
         )
 
 
-def fixup_secret(
+def fixup_secrets(
     args: VarsArgs,
     config: VarsConfig,
-    generator: VarsGenerator,
-    file: VarsFile,
+    backend: VarsGeneratorBackend,
+    files: List[tuple[str, str]],
 ):
-    backend = config.generatorBackends[generator.backend]
+    inputLines = []
+    for generator, filename in files:
+        inputLines.append(f"{generator} {filename}")
+
     binary = build_binary(backend.fixup)
     try:
         subprocess.run(
-            [binary, generator.name, file.name],
+            [binary, "\n".join(inputLines)],
             capture_output=not args.verbose,
             text=True,
             check=True,
         )
     except subprocess.CalledProcessError as e:
         raise VarsError(
-            f"Error running fixup script for secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
+            f"Error running fixup script for backend '{backend.name}':\n{e.stderr}"
         )
 
 
@@ -293,18 +296,20 @@ def rebuild_order(
 
 def fixup_all(args: VarsArgs, config: VarsConfig):
     print("Running fixup scripts:")
-    if args.dry_run:
-        return
 
-    order = execution_order(config)
-    for gen_name in order:
-        generator = config.generators[gen_name]
+    for backend in config.generatorBackends.values():
+        files = config.files_for_backend(backend)
 
-        if config.generatorBackends[generator.backend].fixup:
-            print(f"- '{gen_name}' ({len(generator.files)} file(s))")
+        if not backend.fixup:
+            print(f"- Skipping '{backend.name}' (no fixup script)")
+            continue
+        elif not files:
+            print(f"- Skipping '{backend.name}' (no files)")
+            continue
         else:
-            print(f"- Skipping '{gen_name}' (no fixup script)")
+            print(f"- '{backend.name}' ({len(files)} file(s))")
+
+        if args.dry_run:
             continue
 
-        for file in generator.files.values():
-            fixup_secret(args, config, generator, file)
+        fixup_secrets(args, config, backend, files)
