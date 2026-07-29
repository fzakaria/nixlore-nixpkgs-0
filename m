From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] nixos-vars: replace `nix-vars` with `nixos-vars` everywhere
Date: Wed, 29 Jul 2026 18:52:29 +0000
Message-ID: <547171.patch.7341343b3e14@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/7341343b3e141e7873cd8ab9b13a178adf59a828
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-vars/basic-generators/default.nix   |  20 +-
 pkgs/by-name/ni/nixos-vars/package.nix        |   6 +-
 .../ni/nixos-vars/src/nix_vars/__init__.py    |   0
 .../ni/nixos-vars/src/nix_vars/__main__.py    |   4 -
 .../ni/nixos-vars/src/nix_vars/args.py        |  62 ----
 .../by-name/ni/nixos-vars/src/nix_vars/cli.py | 131 --------
 .../ni/nixos-vars/src/nix_vars/config.py      | 172 ----------
 .../ni/nixos-vars/src/nix_vars/deploy.py      |  21 --
 .../ni/nixos-vars/src/nix_vars/error.py       |   4 -
 .../ni/nixos-vars/src/nix_vars/eval.py        |  63 ----
 .../ni/nixos-vars/src/nix_vars/exec.py        | 315 ------------------
 pkgs/by-name/ni/nixos-vars/src/nix_vars/gc.py |  32 --
 .../ni/nixos-vars/src/nix_vars/generate.py    | 151 ---------
 .../nixos-vars/src/nix_vars/nix/jsonify.nix   |  95 ------
 .../ni/nixos-vars/src/nixos_vars/__init__.py  |   0
 .../ni/nixos-vars/src/nixos_vars/__main__.py  |   4 +
 .../ni/nixos-vars/src/nixos_vars/args.py      |  62 ++++
 .../ni/nixos-vars/src/nixos_vars/cli.py       | 131 ++++++++
 .../ni/nixos-vars/src/nixos_vars/config.py    | 172 ++++++++++
 .../ni/nixos-vars/src/nixos_vars/deploy.py    |  21 ++
 .../ni/nixos-vars/src/nixos_vars/error.py     |   4 +
 .../ni/nixos-vars/src/nixos_vars/eval.py      |  63 ++++
 .../ni/nixos-vars/src/nixos_vars/exec.py      | 315 ++++++++++++++++++
 .../ni/nixos-vars/src/nixos_vars/gc.py        |  32 ++
 .../ni/nixos-vars/src/nixos_vars/generate.py  | 151 +++++++++
 .../nixos-vars/src/nixos_vars/nix/jsonify.nix |  95 ++++++
 pkgs/by-name/ni/nixos-vars/src/pyproject.toml |   4 +-
 27 files changed, 1065 insertions(+), 1065 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/__init__.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/__main__.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/args.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/cli.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/error.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/gc.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/generate.py
 delete mode 100644 pkgs/by-name/ni/nixos-vars/src/nix_vars/nix/jsonify.nix
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/__init__.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/__main__.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/args.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/cli.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/error.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/gc.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/generate.py
 create mode 100644 pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix

diff --git a/nixos/tests/nixos-vars/basic-generators/default.nix b/nixos/tests/nixos-vars/basic-generators/default.nix
index a0d440341b0a..977069e87e0f 100644
--- a/nixos/tests/nixos-vars/basic-generators/default.nix
+++ b/nixos/tests/nixos-vars/basic-generators/default.nix
@@ -23,30 +23,30 @@
   testScript = ''
     machine.wait_for_unit("default.target")
     # We ensure this works even if there's nothing there to garbage collect
-    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config1.nix")
-    machine.succeed("nix-vars generate -f /etc/nixos/config1.nix")
+    machine.succeed("nixos-vars collect-garbage -f /etc/nixos/config1.nix")
+    machine.succeed("nixos-vars generate -f /etc/nixos/config1.nix")
     t.assertEqual("Hewwo placeholder!", machine.succeed("cat /tmp/vars-demo/generators/example/files/example").strip())
     t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived"))
 
-    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix")
+    machine.succeed("nixos-vars collect-garbage -f /etc/nixos/config2.nix")
     machine.succeed("test ! -f /tmp/vars-demo/generators/derived/files/derived")
 
-    machine.succeed("nix-vars generate -f /etc/nixos/config2.nix")
+    machine.succeed("nixos-vars generate -f /etc/nixos/config2.nix")
     t.assertIn("< Hewwo placeholder! >", machine.succeed("cat /tmp/vars-demo/generators/derived/files/derived2"))
 
     # Should be a no-op
-    machine.succeed("nix-vars collect-garbage -f /etc/nixos/config2.nix ")
+    machine.succeed("nixos-vars collect-garbage -f /etc/nixos/config2.nix ")
 
     # "derived" depends on "example"
-    t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g derived"))
-    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example"))
-    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nix-vars generate -f /etc/nixos/config2.nix -g example -g derived"))
+    t.assertIn("Successfully (re)run 1 generator(s).", machine.succeed("nixos-vars generate -f /etc/nixos/config2.nix -g derived"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nixos-vars generate -f /etc/nixos/config2.nix -g example"))
+    t.assertIn("Successfully (re)run 2 generator(s).", machine.succeed("nixos-vars generate -f /etc/nixos/config2.nix -g example -g derived"))
 
     machine.succeed("mkdir /tmp/system")
-    machine.succeed("nix-vars deploy -l /tmp/system -f /etc/nixos/config2.nix")
+    machine.succeed("nixos-vars deploy -l /tmp/system -f /etc/nixos/config2.nix")
     t.assertIn("< Hewwo placeholder!! >", machine.succeed("cat /tmp/system/tmp/vars-demo/derived/derived2"))
 
     # We haven't yet implemented this!
-    machine.fail("nix-vars deploy -f /etc/nixos/config2.nix")
+    machine.fail("nixos-vars deploy -f /etc/nixos/config2.nix")
   '';
 }
diff --git a/pkgs/by-name/ni/nixos-vars/package.nix b/pkgs/by-name/ni/nixos-vars/package.nix
index 5d11f802eb18..2a6bacee1b7e 100644
--- a/pkgs/by-name/ni/nixos-vars/package.nix
+++ b/pkgs/by-name/ni/nixos-vars/package.nix
@@ -10,7 +10,7 @@
 }:
 
 python3Packages.buildPythonApplication {
-  name = "nix-vars";
+  name = "nixos-vars";
   format = "pyproject";
   nativeBuildInputs = [
     python3Packages.setuptools
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication {
   src = ./src;
 
   postFixup = ''
-    wrapProgram $out/bin/nix-vars \
+    wrapProgram $out/bin/nixos-vars \
       --prefix PATH : ${bubblewrap}/bin
   '';
 
@@ -48,6 +48,6 @@ python3Packages.buildPythonApplication {
       lassulus
       prescientmoon
     ];
-    mainProgram = "nix-vars";
+    mainProgram = "nixos-vars";
   };
 }
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/__init__.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/__init__.py
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/__main__.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/__main__.py
deleted file mode 100644
index 9ae637f13cd5..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/__main__.py
+++ /dev/null
@@ -1,4 +0,0 @@
-from .cli import main
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/args.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/args.py
deleted file mode 100644
index 30eb89941859..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/args.py
+++ /dev/null
@@ -1,62 +0,0 @@
-from dataclasses import dataclass
-from pathlib import Path
-from typing import Optional, Any, Self, Mapping, List
-from .error import VarsError
-
-
-@dataclass
-class VarsArgs:
-    file: Optional[Path]
-    flake: Optional[str]
-    json: Optional[str]
-    attr: Optional[str]
-    disable_sandbox: bool
-    dry_run: bool
-    local: Optional[str]  # "deploy" only
-    generators: List[str]  # "generate" only
-    set: Mapping[str, str]  # "generate" only
-    command: str  # gotta figure out how to type this properly
-    verbose: str
-
-    def from_dict(d: Mapping[str, Any]) -> Self:
-        # This one is only in the dict when the "generate" command is used.
-        # I wish we had proper sum types...
-        if "generators" not in d:
-            d["generators"] = []
-        if "local" not in d:
-            d["local"] = None
-
-        setArgDict = dict()
-        if "set" in d:
-            for arg in d["set"]:
-                try:
-                    key, value = arg.split(",")
-                    if key in setArgDict:
-                        raise VarsError(
-                            f"Multiple --set arguments received for generator '{key}'"
-                        )
-                    setArgDict[key] = Path(value)
-                except ValueError:
-                    raise VarsError(f"--set expects key=value pairs: '{arg}' given")
-        d["set"] = setArgDict
-
-        args = VarsArgs(**d)
-
-        configSources = []
-
-        if args.file is not None:
-            configSources.append(args.file)
-        if args.flake is not None:
-            configSources.append(args.flake)
-        if args.json is not None:
-            configSources.append(args.json)
-
-        if len(configSources) != 1:
-            raise VarsError(
-                "Precisely one of the --file, --flake, or --json flags must be provided"
-            )
-
-        if args.attr and not args.file:
-            raise VarsError("--attr is only supported for --file")
-
-        return args
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/cli.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/cli.py
deleted file mode 100644
index 65038bde7304..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/cli.py
+++ /dev/null
@@ -1,131 +0,0 @@
-import argparse
-import sys
-from pathlib import Path
-from .error import VarsError
-from .eval import evaluate_config
-from .generate import generate_vars
-from .gc import collect_garbage
-from .args import VarsArgs
-from .deploy import deploy
-
-
-def common_args(parser: argparse.ArgumentParser):
-    parser.add_argument(
-        "-f",
-        "--file",
-        type=Path,
-        default=None,
-        metavar="<file>",
-        help="Path to config.nix",
-    )
-
-    parser.add_argument(
-        "-F",
-        "--flake",
-        type=str,
-        default=None,
-        metavar="<flake-uri#name>",
-        help="Flake-based alternative to --file",
-    )
-
-    parser.add_argument(
-        "-j",
-        "--json",
-        type=str,
-        default=None,
-        metavar="<file>",
-        help="Parse the vars configuration from the given JSON file",
-    )
-
-    parser.add_argument(
-        "-A",
-        "--attr",
-        type=str,
-        metavar="<attr-path>",
-        help="Gets the attribute at the given path",
-    )
-
-    parser.add_argument(
-        "--dry-run",
-        action="store_true",
-        help="Print what would be done without executing",
-    )
-
-    parser.add_argument(
-        "--no-sandbox",
-        action="store_true",
-        dest="disable_sandbox",
-        help="Do not run the generator scripts inside bubblewrap",
-    )
-
-    parser.add_argument(
-        "-v",
-        "--verbose",
-        action="store_true",
-        help="Print all the logs generated by the various scripts",
-    )
-
-
-def main() -> None:
-    parser = argparse.ArgumentParser(description="vars-ng-ng CLI")
-
-    # Global arguments
-    subparsers = parser.add_subparsers(title="commands", dest="command", required=True)
-
-    eval_parser = subparsers.add_parser("evaluate")
-
-    common_args(eval_parser)
-    gen_parser = subparsers.add_parser("generate", help="(Re)generate secrets")
-    common_args(gen_parser)
-    gen_parser.add_argument(
-        "-g",
-        "--generator",
-        dest="generators",
-        metavar="<generator>",
-        type=str,
-        default=[],
-        action="append",
-        help="Generator(s) to force the regeneration of.",
-    )
-    gen_parser.add_argument(
-        "-s",
-        "--set",
-        dest="set",
-        metavar="<generator=path>",
-        type=str,
-        default=[],
-        action="append",
-        help="Generator(s) to force the regeneration of.",
-    )
-
-    gc_parser = subparsers.add_parser("collect-garbage", help="Delete stale secrets")
-
-    common_args(gc_parser)
-    deploy_parser = subparsers.add_parser("deploy", help="Deploy secrets")
-    common_args(deploy_parser)
-    deploy_parser.add_argument(
-        "-l",
-        "--local",
-        type=str,
-        metavar="<sytem-root>",
-        help="Deploy to a locally attached filesystem",
-    )
-
-    args = parser.parse_args()
-    args = VarsArgs.from_dict(vars(args))
-
-    try:
-        config = evaluate_config(args)
-        if args.command == "evaluate":
-            print(config)
-        elif args.command == "generate":
-            generate_vars(args, config)
-        elif args.command == "collect-garbage":
-            collect_garbage(args, config)
-        elif args.command == "deploy":
-            deploy(args, config)
-        else:
-            raise VarsError(f"Command '{args.command}' is not implemented :(")
-    except VarsError as e:
-        print(str(e), file=sys.stderr)
-        exit(1)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
deleted file mode 100644
index ae58ae9f1565..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
+++ /dev/null
@@ -1,172 +0,0 @@
-from dataclasses import dataclass
-from typing import Mapping, List, Any, Set, Self, Optional
-from .error import VarsError
-
-
-@dataclass
-class VarsPromptBackend:
-    name: str
-    script: str
-
-    def from_jsom(name: str, json: Any) -> Self:
-        return VarsPromptBackend(name=name, script=json["script"])
-
-
-@dataclass
-class VarsPrompt:
-    name: str
-    label: str
-    description: Optional[str]
-    backend: str
-    type: str  # There's probably a way to type this properly..
-
-    def from_jsom(name: str, json: Any) -> Self:
-        return VarsPrompt(
-            name=name,
-            label=json["label"],
-            description=json["description"],
-            backend=json["backend"],
-            type=json["type"],
-        )
-
-
-@dataclass
-class VarsGeneratorBackend:
-    name: str
-    get: Optional[str]
-    set: str
-    exists: str
-    delete: Optional[str]
-    list: Optional[str]
-    fixup: Optional[str]
-    deploy: Optional[str]
-    deployLocal: Optional[str]
-
-    def from_jsom(name: str, json: Any) -> Self:
-        return VarsGeneratorBackend(
-            name=name,
-            get=json["get"],
-            set=json["set"],
-            exists=json["exists"],
-            delete=json.get("delete"),
-            list=json.get("list"),
-            fixup=json.get("fixup"),
-            deploy=json["deploy"],
-            deployLocal=json.get("deployLocal"),
-        )
-
-
-@dataclass
-class VarsFile:
-    name: str
-    deploy: bool
-    secret: bool
-
-    def from_jsom(name: str, json: Any) -> Self:
-        return VarsFile(name=name, deploy=json["deploy"], secret=json["secret"])
-
-
-@dataclass
-class VarsGenerator:
-    name: str
-    backend: str
-    script: str
-    dependencies: List[str]
-    prompts: List[str]
-    files: Mapping[str, VarsFile]
-
-    def from_jsom(name: str, json: Any) -> Self:
-        result = VarsGenerator(
-            name=name,
-            backend=json["backend"],
-            script=json["script"],
-            dependencies=json["dependencies"],
-            prompts=json["prompts"],
-            files={},
-        )
-
-        for k, v in json["files"].items():
-            result.files[k] = VarsFile.from_jsom(k, v)
-
-        return result
-
-
-@dataclass
-class VarsConfig:
-    prompts: Mapping[str, VarsPrompt]
-    promptBackends: Mapping[str, VarsPromptBackend]
-
-    generators: Mapping[str, VarsGenerator]
-    generatorBackends: Mapping[str, VarsGeneratorBackend]
-
-    def from_jsom(json: Any) -> Self:
-        result = VarsConfig({}, {}, {}, {})
-
-        for k, v in json["prompts"].items():
-            result.prompts[k] = VarsPrompt.from_jsom(k, v)
-
-        for k, v in json["promptBackends"].items():
-            result.promptBackends[k] = VarsPromptBackend.from_jsom(k, v)
-
-        for k, v in json["generators"].items():
-            result.generators[k] = VarsGenerator.from_jsom(k, v)
-
-        for k, v in json["generatorBackends"].items():
-            result.generatorBackends[k] = VarsGeneratorBackend.from_jsom(k, v)
-
-        referencedPrompts: Set[str] = set()
-        referencedGenerators: Set[str] = set()
-        referencedGeneratorBackends: Set[str] = set()
-        referencedPromptBackends: Set[str] = set()
-
-        for name, gen in result.generators.items():
-            referencedGenerators.update(gen.dependencies)
-            referencedPrompts.update(gen.prompts)
-            referencedGeneratorBackends.add(gen.backend)
-
-        for name, prompt in result.prompts.items():
-            referencedPromptBackends.add(prompt.backend)
-
-        if missingPromptBackends := referencedPromptBackends - set(
-            result.promptBackends.keys()
-        ):
-            missingList = ", ".join(sorted(missingPromptBackends))
-            raise VarsError(
-                f"The following prompt backends are referenced but not defined: {missingList}"
-            )
-
-        if missingPrompts := referencedPrompts - set(result.prompts.keys()):
-            missingList = ", ".join(sorted(missingPrompts))
-            raise VarsError(
-                f"The following prompts are referenced but not defined: {missingList}"
-            )
-
-        if missingGeneratorBackends := referencedGeneratorBackends - set(
-            result.generatorBackends.keys()
-        ):
-            missingList = ", ".join(sorted(missingGeneratorBackends))
-            raise VarsError(
-                f"The following generator backends are referenced but not defined: {missingList}"
-            )
-
-        if missingGenerators := referencedGenerators - set(result.generators.keys()):
-            missingList = ", ".join(sorted(missingGenerators))
-            raise VarsError(
-                f"The following generators are referenced but not defined: {missingList}"
-            )
-
-        return result
-
-    def files_for_backend(
-        self: Self, backend: VarsGeneratorBackend
-    ) -> List[tuple[str, str]]:
-        files = []
-        for generator in self.generators.values():
-            if generator.backend != backend.name:
-                continue
-
-            for file in generator.files.values():
-                if file.deploy:
-                    files.append((generator.name, file.name))
-
-        return files
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py
deleted file mode 100644
index b66e15ed4763..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/deploy.py
+++ /dev/null
@@ -1,21 +0,0 @@
-from .args import VarsArgs
-from .config import VarsConfig
-from .generate import generate_vars
-from .exec import deploy_secrets
-
-
-def deploy(args: VarsArgs, config: VarsConfig):
-    generate_vars(args, config)
-
-    print(f"Running deploy scripts for {len(config.generatorBackends)} backends:")
-
-    for backend in config.generatorBackends.values():
-        files = config.files_for_backend(backend)
-
-        if not files:
-            print(f"- Skipping '{backend.name}' (no files to deploy)")
-            continue
-
-        print(f"- '{backend.name}' ({len(files)} file(s))")
-        if not args.dry_run:
-            deploy_secrets(args, config, backend, files)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/error.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/error.py
deleted file mode 100644
index 275a7d4dbe80..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/error.py
+++ /dev/null
@@ -1,4 +0,0 @@
-class VarsError(Exception):
-    """Base exception for vars-ng errors."""
-
-    pass
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
deleted file mode 100644
index 133e3a9b6f14..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
+++ /dev/null
@@ -1,63 +0,0 @@
-import json
-import subprocess
-from pathlib import Path
-from typing import Any
-from .error import VarsError
-from .args import VarsArgs
-from .config import VarsConfig
-
-jsonify_path = Path(__file__).parent / "nix" / "jsonify.nix"
-with open(jsonify_path) as f:
-    jsonify_source = f.read()
-
-
-def evaluate_config(args: VarsArgs) -> VarsConfig:
-    return VarsConfig.from_jsom(evaluate_config_raw(args))
-
-
-def evaluate_config_raw(args: VarsArgs) -> Any:
-    if args.json is not None:
-        try:
-            with open(args.json) as f:
-                return json.loads(f.read())
-        except json.decoder.JSONDecodeError as e:
-            raise VarsError(f"Error parsing JSON: {e}")
-    elif args.flake is not None:
-        expr = f"config: ({jsonify_source}) {{ inherit config; }}"
-        evalCommand = [
-            "nix",
-            "eval",
-            "--json",
-            args.flake,
-            "--apply",
-            expr,
-        ]
-
-        if args.verbose:
-            evalCommand.append("--show-trace")
-    elif args.file is not None:
-        expr = f"""
-({jsonify_source}) {{
-    config = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
-}}
-"""
-        evalCommand = [
-            "nix-instantiate",
-            "--eval",
-            "--json",
-            "--strict",
-            "--expr",
-            expr,
-        ]
-
-    try:
-        result = subprocess.run(
-            evalCommand,
-            capture_output=True,
-            text=True,
-            check=True,
-        )
-
-        return json.loads(result.stdout)
-    except subprocess.CalledProcessError as e:
-        raise VarsError(f"Error evaluating nix expression:\n{e.stderr}")
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
deleted file mode 100644
index 213a403a43f6..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
+++ /dev/null
@@ -1,315 +0,0 @@
-import os
-import subprocess
-import graphlib
-import functools
-from typing import List, Set
-from pathlib import Path
-from .config import (
-    VarsConfig,
-    VarsGeneratorBackend,
-    VarsGenerator,
-    VarsFile,
-    VarsPrompt,
-)
-from .error import VarsError
-from .args import VarsArgs
-
-
-@functools.cache
-def build_binary(path: Path) -> Path:
-    try:
-        result = subprocess.run(
-            ["nix-store", "--realise", path],
-            capture_output=True,
-            text=True,
-            check=True,
-        )
-
-        return result.stdout.strip()
-    except subprocess.CalledProcessError as e:
-        raise VarsError(f"Error building '{path}':\n{e.stderr}")
-
-
-def file_exists(
-    args: VarsArgs,
-    backend: VarsGeneratorBackend,
-    generator: VarsGenerator,
-    file: VarsFile,
-) -> bool:
-    binary = build_binary(backend.exists)
-    result = subprocess.run(
-        [binary, generator.name, file.name],
-        capture_output=not args.verbose,
-        text=True,
-    )
-
-    if result.returncode == 42:
-        return False
-
-    try:
-        result.check_returncode()
-        return True
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error running the '{backend.name}/exists' script for '{generator.name}/{file.name}' [Exit code: {e.returncode}]:\n{e.stderr}"
-        )
-
-
-def get_secret(
-    args: VarsArgs,
-    config: VarsConfig,
-    generator: VarsGenerator,
-    file: VarsFile,
-    out: Path,
-):
-    backend = config.generatorBackends[generator.backend]
-    if backend.get is None:
-        raise VarsError(
-            f"Backend '{backend.name}' has no 'get' script, yet the generator ''{generator.name}' requires one"
-        )
-
-    binary = build_binary(backend.get)
-    try:
-        env = os.environ.copy()
-        env["out"] = out
-        subprocess.run(
-            [binary, generator.name, file.name],
-            capture_output=not args.verbose,
-            text=True,
-            check=True,
-            env=env,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error getting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-def set_secret(
-    args: VarsArgs,
-    config: VarsConfig,
-    generator: VarsGenerator,
-    file: VarsFile,
-    at: Path,
-):
-    backend = config.generatorBackends[generator.backend]
-    binary = build_binary(backend.set)
-    try:
-        env = os.environ.copy()
-        env["in"] = at
-        subprocess.run(
-            [binary, generator.name, file.name],
-            capture_output=not args.verbose,
-            text=True,
-            check=True,
-            env=env,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error setting secret '{generator.name}/{file.name}' via the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-# NOTE: we take strings here instead of proper VarsBackend/VarsFile object since
-# the secrets to be deleted might no longer exist in the configuration (e.g.
-# while garbage collecting).
-def delete_secret(
-    args: VarsArgs,
-    config: VarsConfig,
-    backend: VarsGeneratorBackend,
-    gen_name: str,
-    file_name: str,
-):
-    binary = build_binary(backend.delete)
-    try:
-        subprocess.run(
-            [binary, gen_name, file_name],
-            capture_output=not args.verbose,
-            text=True,
-            check=True,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error deleting secret '{gen_name}/{file_name}' via the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-def list_secrets(
-    config: VarsConfig, backend: VarsGeneratorBackend
-) -> Set[tuple[str, str]]:
-    binary = build_binary(backend.list)
-    try:
-        pairs = set()
-        result = subprocess.run(
-            [binary],
-            capture_output=True,
-            text=True,
-            check=True,
-        )
-
-        for line in result.stdout.strip().split("\n"):
-            if not line:
-                continue
-
-            parts = line.strip().split()
-            if len(parts) == 2:
-                pairs.add((parts[0], parts[1]))
-            else:
-                raise VarsError(
-                    f"Malformed output for list script in backend '{backend.name}': {line}"
-                )
-
-        return pairs
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error listing secrets for the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-def fixup_secrets(
-    args: VarsArgs,
-    config: VarsConfig,
-    backend: VarsGeneratorBackend,
-    files: List[tuple[str, str]],
-):
-    inputLines = []
-    for generator, filename in files:
-        inputLines.append(f"{generator} {filename}")
-
-    binary = build_binary(backend.fixup)
-    try:
-        subprocess.run(
-            [binary, "\n".join(inputLines)],
-            capture_output=not args.verbose,
-            text=True,
-            check=True,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error running fixup script for backend '{backend.name}':\n{e.stderr}"
-        )
-
-
-def deploy_secrets(
-    args: VarsArgs,
-    config: VarsConfig,
-    backend: VarsGeneratorBackend,
-    files: List[tuple[str, str]],
-):
-    inputLines = []
-    for generator, filename in files:
-        inputLines.append(f"{generator} {filename}")
-
-    local = args.local is not None
-    script = backend.deployLocal if local else backend.deploy
-    if script is None:
-        scriptName = "deployLocal" if local else "deploy"
-        raise VarsError(
-            f"Backend '{backend.name}' has no '{scriptName}' script, yet the generator ''{generator.name}' requires one"
-        )
-
-    binary = build_binary(script)
-    try:
-        subprocess.run(
-            [binary, args.local] if local else [binary],
-            input="\n".join(inputLines),
-            capture_output=not args.verbose,
-            text=True,
-            check=True,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error running deploy via the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-def run_prompt(config: VarsConfig, prompt: VarsPrompt, out: Path):
-    backend = config.promptBackends[prompt.backend]
-    binary = build_binary(backend.script)
-    try:
-        env = os.environ.copy()
-        env["out"] = out
-        command = [binary, prompt.type, prompt.label]
-        if prompt.description:
-            command.append(prompt.description)
-        subprocess.run(
-            command,
-            env=env,
-            check=True,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error running prompt '{prompt.name}' via the '{backend.name}' backend:\n{e.stderr}"
-        )
-
-
-def execution_order(config: VarsConfig) -> List[str]:
-    ts = graphlib.TopologicalSorter()
-
-    for name, gen in config.generators.items():
-        ts.add(name, *gen.dependencies)
-
-    try:
-        return list(ts.static_order())
-    except Exception as e:
-        raise VarsError(f"Dependency cycle detected in configuration:\n{e}")
-
-
-# Returns a sublist of execution_order which only contains the generators
-# that need to be rebuilt.
-#
-# Optionally accepts a list of generators that must forcefully be included in
-# the returned list.
-def rebuild_order(
-    args: VarsArgs,
-    config: VarsConfig,
-    regenerate: List[str],
-) -> List[str]:
-    order = []
-
-    print("Rebuild order:")
-    for item in execution_order(config):
-        generator = config.generators[item]
-
-        if item in regenerate:
-            print(f"- '{item}' (forced)")
-            order.append(item)
-            continue
-
-        for dep in generator.dependencies:
-            if dep in order:
-                print(f"- '{item}' (dependency '{dep}' has changed)")
-                order.append(item)
-                break
-        else:
-            for file in generator.files.values():
-                backend = config.generatorBackends[generator.backend]
-                if not file_exists(args, backend, generator, file):
-                    print(f"- '{item}' (file '{file.name}' is missing)")
-                    order.append(item)
-                    break
-            else:
-                print(f"- Skipping '{item}'")
-
-    return order
-
-
-def fixup_all(args: VarsArgs, config: VarsConfig):
-    print("Running fixup scripts:")
-
-    for backend in config.generatorBackends.values():
-        files = config.files_for_backend(backend)
-
-        if not backend.fixup:
-            print(f"- Skipping '{backend.name}' (no fixup script)")
-            continue
-        elif not files:
-            print(f"- Skipping '{backend.name}' (no files)")
-            continue
-        else:
-            print(f"- '{backend.name}' ({len(files)} file(s))")
-
-        if args.dry_run:
-            continue
-
-        fixup_secrets(args, config, backend, files)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/gc.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/gc.py
deleted file mode 100644
index cf889779d573..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/gc.py
+++ /dev/null
@@ -1,32 +0,0 @@
-from .args import VarsArgs
-from .config import VarsConfig
-from .exec import list_secrets, delete_secret, fixup_all
-
-
-def collect_garbage(args: VarsArgs, config: VarsConfig):
-    for backend in config.generatorBackends.values():
-        if not backend.list or not backend.delete:
-            print(f"Skipping '{backend.name}': missing 'list' or 'delete' script")
-
-            continue
-
-        secrets = list_secrets(config, backend)
-        specified = set()
-        for generator in config.generators.values():
-            for file in generator.files.values():
-                specified.add((generator.name, file.name))
-
-        unspecified = secrets - specified
-        if not unspecified:
-            print(f"Skipping '{backend.name}': nothing to collect")
-            continue
-
-        print(f"Backend '{backend.name}':")
-        for gen_name, file_name in sorted(unspecified):
-            if args.dry_run:
-                print(f"- Would delete '{gen_name}/{file_name}'")
-            else:
-                print(f"- Deleting '{gen_name}/{file_name}'")
-                delete_secret(args, file, backend, gen_name, file_name)
-
-    fixup_all(args, config)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/generate.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/generate.py
deleted file mode 100644
index 063ff3b7bcc3..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/generate.py
+++ /dev/null
@@ -1,151 +0,0 @@
-import os
-import tempfile
-import subprocess
-from pathlib import Path
-from .args import VarsArgs
-from .config import VarsConfig
-from .exec import (
-    rebuild_order,
-    build_binary,
-    get_secret,
-    set_secret,
-    fixup_all,
-    run_prompt,
-)
-from .error import VarsError
-
-
-def generate_vars(args: VarsArgs, config: VarsConfig):
-    order = rebuild_order(args, config, args.generators)
-
-    for gen_name in args.generators:
-        if gen_name not in config.generators:
-            raise VarsError(f"Invalid generator '{gen_name}'")
-
-    # NOTE: we are going to run the scripts inside bubblewrap, thus sharing a
-    # single temporary directory is not a concern.
-    with tempfile.TemporaryDirectory() as temp:
-        temp = Path(temp)
-
-        print("Evaluating prompts:")
-
-        prompt_dir = temp / "prompts"
-        os.makedirs(prompt_dir)
-
-        for prompt in config.prompts.values():
-            required_by = []
-            for gen_name in order:
-                generator = config.generators[gen_name]
-                if prompt.name in generator.prompts:
-                    required_by.append(gen_name)
-
-            if required_by:
-                requirements = ", ".join(f"'{r}'" for r in required_by)
-                print(f"- '{prompt.name}' (required by {requirements})")
-
-                if not args.dry_run:
-                    run_prompt(config, prompt, prompt_dir / prompt.name)
-            else:
-                print(f"- Skipping '{prompt.name}'")
-
-        for entry in order:
-            in_dir = temp / "generators" / entry / "in"
-            os.makedirs(in_dir)
-
-            out_dir = temp / "generators" / entry / "out"
-            os.makedirs(out_dir)
-
-            prompt_in_dir = temp / "generators" / entry / "prompts"
-            os.makedirs(prompt_in_dir)
-
-            generator = config.generators[entry]
-            binary = build_binary(generator.script)
-
-            print(f"Generating '{entry}'")
-            if args.dry_run:
-                continue
-
-            for name in generator.prompts:
-                (prompt_dir / name).copy(prompt_in_dir / name)
-
-            for dep_name in generator.dependencies:
-                dep = config.generators[dep_name]
-                os.makedirs(in_dir / dep_name)
-                for file in dep.files.values():
-                    try:
-                        get_secret(
-                            args,
-                            config,
-                            dep,
-                            file,
-                            in_dir / dep_name / file.name,
-                        )
-                    except subprocess.CalledProcessError as e:
-                        raise VarsError(
-                            f"Error getting '{entry}/{file.name}': {e.stderr}"
-                        )
-
-            try:
-                env = os.environ.copy()
-                env["in"] = in_dir
-                env["out"] = out_dir
-
-                if args.disable_sandbox:
-                    subprocess.run(
-                        [binary],
-                        env=env,
-                        capture_output=not args.verbose,
-                        check=True,
-                        text=True,
-                    )
-                else:
-                    subprocess.run(
-                        [
-                            "bwrap",
-                            "--unshare-all",
-                            "--ro-bind",
-                            "/nix/store",
-                            "/nix/store",
-                            "--ro-bind",
-                            "/bin",
-                            "/bin",
-                            "--ro-bind",
-                            "/usr/bin",
-                            "/usr/bin",
-                            "--ro-bind",
-                            in_dir,
-                            in_dir,
-                            "--ro-bind",
-                            prompt_in_dir,
-                            prompt_in_dir,
-                            "--bind",
-                            out_dir,
-                            out_dir,
-                            "--clearenv",
-                            "--setenv",
-                            "in",
-                            in_dir,
-                            "--setenv",
-                            "out",
-                            out_dir,
-                            "--setenv",
-                            "prompts",
-                            prompt_in_dir,
-                            binary,
-                        ],
-                        capture_output=not args.verbose,
-                        check=True,
-                        text=True,
-                    )
-            except subprocess.CalledProcessError as e:
-                raise VarsError(f"Error generating '{entry}': {e.stderr}")
-
-            for file in generator.files.values():
-                try:
-                    set_secret(args, config, generator, file, out_dir / file.name)
-                except subprocess.CalledProcessError as e:
-                    raise VarsError(f"Error setting '{entry}/{file.name}': {e.stderr}")
-
-    print(f"Successfully (re)run {len(order)} generator(s).")
-
-    fixup_all(args, config)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nix_vars/nix/jsonify.nix
deleted file mode 100644
index ca3a3d3fbcbf..000000000000
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/nix/jsonify.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-# Takes a configuration and prepares it to be consumed by the Python side.
-# There's three kinds of supported configurations:
-# - unevaluated NixOS configurations (will be evaluated with the target Nixpkgs
-#   instance
-# - evaluated NixOS configurations (the options will be extracted from the
-#   respective NixOS module)
-# - evaluated vars configurations (the script will then be a NOOP)
-#
-# Note that this is *not* a NixOS module! This will be evaluated by the vars
-# CLI.
-{
-  config,
-  pkgsHost ? null,
-  pkgsTarget ? null,
-}:
-let
-  pkgsTarget' =
-    if pkgsTarget != null then
-      pkgsTarget
-    else if config._type or null == "configuration" then
-      config.pkgs
-    else
-      import <nixpkgs> { };
-
-  pkgsHost' = if pkgsHost != null then pkgsHost else pkgsTarget';
-
-  inherit (pkgsHost') lib;
-
-  # If the configuration has been evaluated already, simply keep it that way.
-  # Otherwise, evaluate it.
-  cfg =
-    if config._type or null == "configuration" then
-      config.config.vars
-    else
-      (import (pkgsTarget'.path + "/nixos/lib/eval-config.nix") {
-        modules = [ config ];
-      }).config.vars;
-
-  evalDeferredPackage =
-    pkg:
-    if pkg == null then
-      null
-    else
-      let
-        forced = pkg pkgsHost';
-        drv =
-          if forced.type or null == "derivation" then
-            forced
-          else
-            pkgsHost'.writeScript "vars-wrapper-script" ''
-              #!/bin/sh
-              exec ${forced} "$@"
-            '';
-      in
-      drv.drvPath;
-in
-# Make this call idempotent
-if config._type or null == "vars-configuration" then
-  config
-else
-  {
-    _type = "vars-configuration";
-
-    promptBackends = lib.mapAttrs (_: backend: {
-      script = evalDeferredPackage backend.script;
-    }) cfg.promptBackends;
-
-    prompts = lib.mapAttrs (_: prompt: {
-      inherit (prompt)
-        label
-        description
-        type
-        backend
-        ;
-    }) cfg.prompts;
-
-    generatorBackends = lib.mapAttrs (_: backend: {
-      get = evalDeferredPackage backend.get;
-      set = evalDeferredPackage backend.set;
-      exists = evalDeferredPackage backend.exists;
-      delete = evalDeferredPackage backend.delete;
-      list = evalDeferredPackage backend.list;
-      fixup = evalDeferredPackage backend.fixup;
-      deploy = evalDeferredPackage backend.deploy;
-      deployLocal = evalDeferredPackage backend.deployLocal;
-    }) cfg.generatorBackends;
-
-    generators = lib.mapAttrs (_: generator: {
-      inherit (generator) prompts dependencies backend;
-      script = evalDeferredPackage generator.script;
-      files = lib.mapAttrs (_: file: {
-        inherit (file) name deploy secret;
-      }) generator.files;
-    }) cfg.generators;
-  }
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/__init__.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/__init__.py
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/__main__.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/__main__.py
new file mode 100644
index 000000000000..9ae637f13cd5
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/__main__.py
@@ -0,0 +1,4 @@
+from .cli import main
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/args.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/args.py
new file mode 100644
index 000000000000..30eb89941859
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/args.py
@@ -0,0 +1,62 @@
+from dataclasses import dataclass
+from pathlib import Path
+from typing import Optional, Any, Self, Mapping, List
+from .error import VarsError
+
+
+@dataclass
+class VarsArgs:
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
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/cli.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/cli.py
new file mode 100644
index 000000000000..65038bde7304
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/cli.py
@@ -0,0 +1,131 @@
+import argparse
+import sys
+from pathlib import Path
+from .error import VarsError
+from .eval import evaluate_config
+from .generate import generate_vars
+from .gc import collect_garbage
+from .args import VarsArgs
+from .deploy import deploy
+
+
+def common_args(parser: argparse.ArgumentParser):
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
+
+
+def main() -> None:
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
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
new file mode 100644
index 000000000000..ae58ae9f1565
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
@@ -0,0 +1,172 @@
+from dataclasses import dataclass
+from typing import Mapping, List, Any, Set, Self, Optional
+from .error import VarsError
+
+
+@dataclass
+class VarsPromptBackend:
+    name: str
+    script: str
+
+    def from_jsom(name: str, json: Any) -> Self:
+        return VarsPromptBackend(name=name, script=json["script"])
+
+
+@dataclass
+class VarsPrompt:
+    name: str
+    label: str
+    description: Optional[str]
+    backend: str
+    type: str  # There's probably a way to type this properly..
+
+    def from_jsom(name: str, json: Any) -> Self:
+        return VarsPrompt(
+            name=name,
+            label=json["label"],
+            description=json["description"],
+            backend=json["backend"],
+            type=json["type"],
+        )
+
+
+@dataclass
+class VarsGeneratorBackend:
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
+
+
+@dataclass
+class VarsFile:
+    name: str
+    deploy: bool
+    secret: bool
+
+    def from_jsom(name: str, json: Any) -> Self:
+        return VarsFile(name=name, deploy=json["deploy"], secret=json["secret"])
+
+
+@dataclass
+class VarsGenerator:
+    name: str
+    backend: str
+    script: str
+    dependencies: List[str]
+    prompts: List[str]
+    files: Mapping[str, VarsFile]
+
+    def from_jsom(name: str, json: Any) -> Self:
+        result = VarsGenerator(
+            name=name,
+            backend=json["backend"],
+            script=json["script"],
+            dependencies=json["dependencies"],
+            prompts=json["prompts"],
+            files={},
+        )
+
+        for k, v in json["files"].items():
+            result.files[k] = VarsFile.from_jsom(k, v)
+
+        return result
+
+
+@dataclass
+class VarsConfig:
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
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py
new file mode 100644
index 000000000000..b66e15ed4763
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py
@@ -0,0 +1,21 @@
+from .args import VarsArgs
+from .config import VarsConfig
+from .generate import generate_vars
+from .exec import deploy_secrets
+
+
+def deploy(args: VarsArgs, config: VarsConfig):
+    generate_vars(args, config)
+
+    print(f"Running deploy scripts for {len(config.generatorBackends)} backends:")
+
+    for backend in config.generatorBackends.values():
+        files = config.files_for_backend(backend)
+
+        if not files:
+            print(f"- Skipping '{backend.name}' (no files to deploy)")
+            continue
+
+        print(f"- '{backend.name}' ({len(files)} file(s))")
+        if not args.dry_run:
+            deploy_secrets(args, config, backend, files)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/error.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/error.py
new file mode 100644
index 000000000000..275a7d4dbe80
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/error.py
@@ -0,0 +1,4 @@
+class VarsError(Exception):
+    """Base exception for vars-ng errors."""
+
+    pass
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
new file mode 100644
index 000000000000..133e3a9b6f14
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
@@ -0,0 +1,63 @@
+import json
+import subprocess
+from pathlib import Path
+from typing import Any
+from .error import VarsError
+from .args import VarsArgs
+from .config import VarsConfig
+
+jsonify_path = Path(__file__).parent / "nix" / "jsonify.nix"
+with open(jsonify_path) as f:
+    jsonify_source = f.read()
+
+
+def evaluate_config(args: VarsArgs) -> VarsConfig:
+    return VarsConfig.from_jsom(evaluate_config_raw(args))
+
+
+def evaluate_config_raw(args: VarsArgs) -> Any:
+    if args.json is not None:
+        try:
+            with open(args.json) as f:
+                return json.loads(f.read())
+        except json.decoder.JSONDecodeError as e:
+            raise VarsError(f"Error parsing JSON: {e}")
+    elif args.flake is not None:
+        expr = f"config: ({jsonify_source}) {{ inherit config; }}"
+        evalCommand = [
+            "nix",
+            "eval",
+            "--json",
+            args.flake,
+            "--apply",
+            expr,
+        ]
+
+        if args.verbose:
+            evalCommand.append("--show-trace")
+    elif args.file is not None:
+        expr = f"""
+({jsonify_source}) {{
+    config = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
+}}
+"""
+        evalCommand = [
+            "nix-instantiate",
+            "--eval",
+            "--json",
+            "--strict",
+            "--expr",
+            expr,
+        ]
+
+    try:
+        result = subprocess.run(
+            evalCommand,
+            capture_output=True,
+            text=True,
+            check=True,
+        )
+
+        return json.loads(result.stdout)
+    except subprocess.CalledProcessError as e:
+        raise VarsError(f"Error evaluating nix expression:\n{e.stderr}")
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
new file mode 100644
index 000000000000..213a403a43f6
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
@@ -0,0 +1,315 @@
+import os
+import subprocess
+import graphlib
+import functools
+from typing import List, Set
+from pathlib import Path
+from .config import (
+    VarsConfig,
+    VarsGeneratorBackend,
+    VarsGenerator,
+    VarsFile,
+    VarsPrompt,
+)
+from .error import VarsError
+from .args import VarsArgs
+
+
+@functools.cache
+def build_binary(path: Path) -> Path:
+    try:
+        result = subprocess.run(
+            ["nix-store", "--realise", path],
+            capture_output=True,
+            text=True,
+            check=True,
+        )
+
+        return result.stdout.strip()
+    except subprocess.CalledProcessError as e:
+        raise VarsError(f"Error building '{path}':\n{e.stderr}")
+
+
+def file_exists(
+    args: VarsArgs,
+    backend: VarsGeneratorBackend,
+    generator: VarsGenerator,
+    file: VarsFile,
+) -> bool:
+    binary = build_binary(backend.exists)
+    result = subprocess.run(
+        [binary, generator.name, file.name],
+        capture_output=not args.verbose,
+        text=True,
+    )
+
+    if result.returncode == 42:
+        return False
+
+    try:
+        result.check_returncode()
+        return True
+    except subprocess.CalledProcessError as e:
+        raise VarsError(
+            f"Error running the '{backend.name}/exists' script for '{generator.name}/{file.name}' [Exit code: {e.returncode}]:\n{e.stderr}"
+        )
+
+
+def get_secret(
+    args: VarsArgs,
+    config: VarsConfig,
+    generator: VarsGenerator,
+    file: VarsFile,
+    out: Path,
+):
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
+
+
+def set_secret(
+    args: VarsArgs,
+    config: VarsConfig,
+    generator: VarsGenerator,
+    file: VarsFile,
+    at: Path,
+):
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
+
+
+# NOTE: we take strings here instead of proper VarsBackend/VarsFile object since
+# the secrets to be deleted might no longer exist in the configuration (e.g.
+# while garbage collecting).
+def delete_secret(
+    args: VarsArgs,
+    config: VarsConfig,
+    backend: VarsGeneratorBackend,
+    gen_name: str,
+    file_name: str,
+):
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
+
+
+def list_secrets(
+    config: VarsConfig, backend: VarsGeneratorBackend
+) -> Set[tuple[str, str]]:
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
+
+
+def fixup_secrets(
+    args: VarsArgs,
+    config: VarsConfig,
+    backend: VarsGeneratorBackend,
+    files: List[tuple[str, str]],
+):
+    inputLines = []
+    for generator, filename in files:
+        inputLines.append(f"{generator} {filename}")
+
+    binary = build_binary(backend.fixup)
+    try:
+        subprocess.run(
+            [binary, "\n".join(inputLines)],
+            capture_output=not args.verbose,
+            text=True,
+            check=True,
+        )
+    except subprocess.CalledProcessError as e:
+        raise VarsError(
+            f"Error running fixup script for backend '{backend.name}':\n{e.stderr}"
+        )
+
+
+def deploy_secrets(
+    args: VarsArgs,
+    config: VarsConfig,
+    backend: VarsGeneratorBackend,
+    files: List[tuple[str, str]],
+):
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
+
+
+def run_prompt(config: VarsConfig, prompt: VarsPrompt, out: Path):
+    backend = config.promptBackends[prompt.backend]
+    binary = build_binary(backend.script)
+    try:
+        env = os.environ.copy()
+        env["out"] = out
+        command = [binary, prompt.type, prompt.label]
+        if prompt.description:
+            command.append(prompt.description)
+        subprocess.run(
+            command,
+            env=env,
+            check=True,
+        )
+    except subprocess.CalledProcessError as e:
+        raise VarsError(
+            f"Error running prompt '{prompt.name}' via the '{backend.name}' backend:\n{e.stderr}"
+        )
+
+
+def execution_order(config: VarsConfig) -> List[str]:
+    ts = graphlib.TopologicalSorter()
+
+    for name, gen in config.generators.items():
+        ts.add(name, *gen.dependencies)
+
+    try:
+        return list(ts.static_order())
+    except Exception as e:
+        raise VarsError(f"Dependency cycle detected in configuration:\n{e}")
+
+
+# Returns a sublist of execution_order which only contains the generators
+# that need to be rebuilt.
+#
+# Optionally accepts a list of generators that must forcefully be included in
+# the returned list.
+def rebuild_order(
+    args: VarsArgs,
+    config: VarsConfig,
+    regenerate: List[str],
+) -> List[str]:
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
+
+
+def fixup_all(args: VarsArgs, config: VarsConfig):
+    print("Running fixup scripts:")
+
+    for backend in config.generatorBackends.values():
+        files = config.files_for_backend(backend)
+
+        if not backend.fixup:
+            print(f"- Skipping '{backend.name}' (no fixup script)")
+            continue
+        elif not files:
+            print(f"- Skipping '{backend.name}' (no files)")
+            continue
+        else:
+            print(f"- '{backend.name}' ({len(files)} file(s))")
+
+        if args.dry_run:
+            continue
+
+        fixup_secrets(args, config, backend, files)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/gc.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/gc.py
new file mode 100644
index 000000000000..cf889779d573
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/gc.py
@@ -0,0 +1,32 @@
+from .args import VarsArgs
+from .config import VarsConfig
+from .exec import list_secrets, delete_secret, fixup_all
+
+
+def collect_garbage(args: VarsArgs, config: VarsConfig):
+    for backend in config.generatorBackends.values():
+        if not backend.list or not backend.delete:
+            print(f"Skipping '{backend.name}': missing 'list' or 'delete' script")
+
+            continue
+
+        secrets = list_secrets(config, backend)
+        specified = set()
+        for generator in config.generators.values():
+            for file in generator.files.values():
+                specified.add((generator.name, file.name))
+
+        unspecified = secrets - specified
+        if not unspecified:
+            print(f"Skipping '{backend.name}': nothing to collect")
+            continue
+
+        print(f"Backend '{backend.name}':")
+        for gen_name, file_name in sorted(unspecified):
+            if args.dry_run:
+                print(f"- Would delete '{gen_name}/{file_name}'")
+            else:
+                print(f"- Deleting '{gen_name}/{file_name}'")
+                delete_secret(args, file, backend, gen_name, file_name)
+
+    fixup_all(args, config)
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/generate.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/generate.py
new file mode 100644
index 000000000000..063ff3b7bcc3
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/generate.py
@@ -0,0 +1,151 @@
+import os
+import tempfile
+import subprocess
+from pathlib import Path
+from .args import VarsArgs
+from .config import VarsConfig
+from .exec import (
+    rebuild_order,
+    build_binary,
+    get_secret,
+    set_secret,
+    fixup_all,
+    run_prompt,
+)
+from .error import VarsError
+
+
+def generate_vars(args: VarsArgs, config: VarsConfig):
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
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
new file mode 100644
index 000000000000..ca3a3d3fbcbf
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
@@ -0,0 +1,95 @@
+# Takes a configuration and prepares it to be consumed by the Python side.
+# There's three kinds of supported configurations:
+# - unevaluated NixOS configurations (will be evaluated with the target Nixpkgs
+#   instance
+# - evaluated NixOS configurations (the options will be extracted from the
+#   respective NixOS module)
+# - evaluated vars configurations (the script will then be a NOOP)
+#
+# Note that this is *not* a NixOS module! This will be evaluated by the vars
+# CLI.
+{
+  config,
+  pkgsHost ? null,
+  pkgsTarget ? null,
+}:
+let
+  pkgsTarget' =
+    if pkgsTarget != null then
+      pkgsTarget
+    else if config._type or null == "configuration" then
+      config.pkgs
+    else
+      import <nixpkgs> { };
+
+  pkgsHost' = if pkgsHost != null then pkgsHost else pkgsTarget';
+
+  inherit (pkgsHost') lib;
+
+  # If the configuration has been evaluated already, simply keep it that way.
+  # Otherwise, evaluate it.
+  cfg =
+    if config._type or null == "configuration" then
+      config.config.vars
+    else
+      (import (pkgsTarget'.path + "/nixos/lib/eval-config.nix") {
+        modules = [ config ];
+      }).config.vars;
+
+  evalDeferredPackage =
+    pkg:
+    if pkg == null then
+      null
+    else
+      let
+        forced = pkg pkgsHost';
+        drv =
+          if forced.type or null == "derivation" then
+            forced
+          else
+            pkgsHost'.writeScript "vars-wrapper-script" ''
+              #!/bin/sh
+              exec ${forced} "$@"
+            '';
+      in
+      drv.drvPath;
+in
+# Make this call idempotent
+if config._type or null == "vars-configuration" then
+  config
+else
+  {
+    _type = "vars-configuration";
+
+    promptBackends = lib.mapAttrs (_: backend: {
+      script = evalDeferredPackage backend.script;
+    }) cfg.promptBackends;
+
+    prompts = lib.mapAttrs (_: prompt: {
+      inherit (prompt)
+        label
+        description
+        type
+        backend
+        ;
+    }) cfg.prompts;
+
+    generatorBackends = lib.mapAttrs (_: backend: {
+      get = evalDeferredPackage backend.get;
+      set = evalDeferredPackage backend.set;
+      exists = evalDeferredPackage backend.exists;
+      delete = evalDeferredPackage backend.delete;
+      list = evalDeferredPackage backend.list;
+      fixup = evalDeferredPackage backend.fixup;
+      deploy = evalDeferredPackage backend.deploy;
+      deployLocal = evalDeferredPackage backend.deployLocal;
+    }) cfg.generatorBackends;
+
+    generators = lib.mapAttrs (_: generator: {
+      inherit (generator) prompts dependencies backend;
+      script = evalDeferredPackage generator.script;
+      files = lib.mapAttrs (_: file: {
+        inherit (file) name deploy secret;
+      }) generator.files;
+    }) cfg.generators;
+  }
diff --git a/pkgs/by-name/ni/nixos-vars/src/pyproject.toml b/pkgs/by-name/ni/nixos-vars/src/pyproject.toml
index 9950099e9330..42997e8b3420 100644
--- a/pkgs/by-name/ni/nixos-vars/src/pyproject.toml
+++ b/pkgs/by-name/ni/nixos-vars/src/pyproject.toml
@@ -1,9 +1,9 @@
 [project]
-name = "nix-vars"
+name = "nixos-vars"
 version = "0.1.0"
 
 [project.scripts]
-nix-vars = "nix_vars.cli:main"
+nixos-vars = "nixos_vars.cli:main"
 
 [tool.setuptools.package-data]
 nix_vars = ["nix/*"]
