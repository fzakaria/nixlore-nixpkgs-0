From: "lair001" <lair001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release-starport-9: init at 0.1.0
Date: Wed, 09 Dec 2026 00:56:11 +0000
Message-ID: <599654.patch.83d08c01d13a@nixpkgs.nixlore.dev>
In-Reply-To: <599654@nixpkgs.nixlore.dev>
References: <599654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599654/commits/83d08c01d13a07af5dd32669aef8e7f886be36a7
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../by-name/re/release-starport-9/package.nix | 64 +++++++++++++
 .../re/release-starport-9/smoke-test.py       | 90 +++++++++++++++++++
 2 files changed, 154 insertions(+)
 create mode 100644 pkgs/by-name/re/release-starport-9/package.nix
 create mode 100644 pkgs/by-name/re/release-starport-9/smoke-test.py

diff --git a/pkgs/by-name/re/release-starport-9/package.nix b/pkgs/by-name/re/release-starport-9/package.nix
new file mode 100644
index 000000000000..c426b01e9e4f
--- /dev/null
+++ b/pkgs/by-name/re/release-starport-9/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gh,
+  python3,
+  runCommand,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "release-starport-9";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Knowledge-Forge-AI";
+    repo = "release-starport-9";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o6svzEH4tF9yg7ES0QZiSEIQonBOy+mXsBWsu+dfvvk=";
+  };
+
+  # Upstream pins the exact flit_core release it qualified with.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"flit_core==4.2.0"' '"flit_core"'
+  '';
+
+  # The in-tree backend (packaging/rs9_build.py) stages the curated CLI
+  # modules and then delegates to flit_core.
+  build-system = [ python3Packages.flit-core ];
+
+  # `rs9 instance github` drives the GitHub CLI. Suffixing keeps a gh the
+  # user already has on PATH in front of this one.
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ gh ])
+  ];
+
+  pythonImportsCheck = [ "rs9" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.smoke = runCommand "${finalAttrs.pname}-smoke-test" { } ''
+      export HOME="$TMPDIR"
+      ${lib.getExe python3} ${./smoke-test.py} ${finalAttrs.finalPackage} ${finalAttrs.version} ${finalAttrs.src}
+      touch "$out"
+    '';
+  };
+
+  meta = {
+    description = "Offline release-configuration validation and publication-intent CLI";
+    homepage = "https://github.com/Knowledge-Forge-AI/release-starport-9";
+    changelog = "https://github.com/Knowledge-Forge-AI/release-starport-9/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ lair001 ];
+    mainProgram = "rs9";
+  };
+})
diff --git a/pkgs/by-name/re/release-starport-9/smoke-test.py b/pkgs/by-name/re/release-starport-9/smoke-test.py
new file mode 100644
index 000000000000..b00d82a04a10
--- /dev/null
+++ b/pkgs/by-name/re/release-starport-9/smoke-test.py
@@ -0,0 +1,90 @@
+"""Exercise the installed rs9 offline commands without network access."""
+
+import json
+from pathlib import Path
+import shutil
+import subprocess
+import sys
+import tempfile
+
+prefix = Path(sys.argv[1])
+version = sys.argv[2]
+src = Path(sys.argv[3])
+cli = prefix / "bin/rs9"
+templates = next(prefix.glob("lib/python3*/site-packages/rs9/_resources/consumer"))
+example = src / "examples/theme-forge/theme-forge-nebular-fusion"
+destinations = src / "examples/destinations.example.toml"
+
+
+def run(*args, expected=0):
+    p = subprocess.run(
+        [str(cli), *map(str, args)],
+        input="",
+        text=True,
+        capture_output=True,
+        timeout=60,
+    )
+    assert p.returncode == expected, (args, p.returncode, p.stdout, p.stderr)
+    # Failures write their JSON envelope to stderr.
+    return p.stdout if expected == 0 else p.stderr
+
+
+def run_json(*args, expected=0):
+    return json.loads(run("--json", *args, expected=expected))
+
+
+assert run("--version").strip() == version
+assert "project" in run("--help")
+doctor = run_json("doctor")
+assert doctor["ok"] is True and doctor["command"] == "doctor", doctor
+
+with tempfile.TemporaryDirectory() as td:
+    work = Path(td).resolve()
+
+    # A minimal project built from the packaged consumer templates.
+    project = work / "project"
+    (project / ".rs9").mkdir(parents=True)
+    for name in ("project.toml", "releases.toml"):
+        shutil.copyfile(templates / name, project / ".rs9" / name)
+    (project / "LICENSE").write_text("MIT License\n")
+    result = run_json("project", "validate", project)
+    assert result["ok"] is True and result["result"]["status"] == "valid", result
+
+    # A project without its releases file is rejected.
+    (project / ".rs9/releases.toml").unlink()
+    rejected = run_json("project", "validate", project, expected=1)
+    assert rejected["ok"] is False, rejected
+
+    # The upstream example with destination routing, and its offline intent.
+    result = run_json("project", "validate", example, "--destinations", destinations)
+    assert result["result"]["destinationsValidated"] is True, result
+    intent = run_json(
+        "project", "intent", example, "--destinations", destinations, "--version", "0.8.0"
+    )["result"]
+    assert intent["remoteState"] == "unknown", intent
+    assert intent["publicationAuthority"] is False, intent
+    normalized = work / "normalized.json"
+    normalized.write_text(json.dumps(intent["intent"]))
+
+    # Homebrew rendering rejects payload facts with unknown fields and
+    # leaves no output behind.
+    facts = work / "facts.json"
+    facts.write_text(json.dumps({"name": "x.tar.gz", "unexpected": True}))
+    output = work / "formula"
+    rendered = run_json(
+        "adapter",
+        "homebrew",
+        "render",
+        "--normalized",
+        normalized,
+        "--payload-facts",
+        facts,
+        "--variant",
+        "cli-archive",
+        "--output",
+        output,
+        expected=1,
+    )
+    assert rendered["ok"] is False, rendered
+    assert not output.exists(), "rejected render left output behind"
+print("rs9: version, doctor, validate, rejection, intent and render rejection passed")
