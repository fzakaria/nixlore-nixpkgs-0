From: "Samuel Lair" <lair001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] theme-forge-solar-sail: init at 0.3.0
Date: Tue, 08 Dec 2026 21:20:26 +0000
Message-ID: <599573.patch.b3b616fcbf3f@nixpkgs.nixlore.dev>
In-Reply-To: <599573@nixpkgs.nixlore.dev>
References: <599573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599573/commits/b3b616fcbf3f3900ac2f9c81766e7a6d278713cf
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../th/theme-forge-solar-sail/package.nix     | 59 +++++++++++++++++++
 .../th/theme-forge-solar-sail/smoke-test.py   | 49 +++++++++++++++
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/th/theme-forge-solar-sail/package.nix
 create mode 100644 pkgs/by-name/th/theme-forge-solar-sail/smoke-test.py

diff --git a/pkgs/by-name/th/theme-forge-solar-sail/package.nix b/pkgs/by-name/th/theme-forge-solar-sail/package.nix
new file mode 100644
index 000000000000..24406e315536
--- /dev/null
+++ b/pkgs/by-name/th/theme-forge-solar-sail/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_22,
+  python3,
+  runCommand,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "theme-forge-solar-sail";
+  version = "0.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Knowledge-Forge-AI";
+    repo = "theme-forge-solar-sail";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KqhwZAuTRcL4J0JERVbGATWJM9rNTj1Mz8iPXXAYryM=";
+  };
+
+  npmDepsHash = "sha256-fpuicjhioNDqtXsLCryjaI90Wk5abhHAiX6mysmWdSg=";
+
+  nodejs = nodejs_22;
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  makeWrapperArgs = [
+    "--unset"
+    "NODE_PATH"
+    "--unset"
+    "NODE_OPTIONS"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.smoke = runCommand "${finalAttrs.pname}-smoke-test" { } ''
+      export HOME="$TMPDIR"
+      ${lib.getExe python3} ${./smoke-test.py} ${finalAttrs.finalPackage} ${finalAttrs.version}
+      touch "$out"
+    '';
+  };
+
+  meta = {
+    description = "Tailwind v4 and shadcn/ui application theme compiler and CLI";
+    homepage = "https://github.com/Knowledge-Forge-AI/theme-forge-solar-sail";
+    changelog = "https://github.com/Knowledge-Forge-AI/theme-forge-solar-sail/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ lair001 ];
+    mainProgram = "tfss";
+    platforms = nodejs_22.meta.platforms;
+  };
+})
diff --git a/pkgs/by-name/th/theme-forge-solar-sail/smoke-test.py b/pkgs/by-name/th/theme-forge-solar-sail/smoke-test.py
new file mode 100644
index 000000000000..b156f4e759bd
--- /dev/null
+++ b/pkgs/by-name/th/theme-forge-solar-sail/smoke-test.py
@@ -0,0 +1,49 @@
+"""Exercise the installed Solar Sail compiler without network or user files."""
+
+import hashlib
+import json
+from pathlib import Path
+import subprocess
+import sys
+import tempfile
+
+prefix = Path(sys.argv[1])
+version = sys.argv[2]
+cli = prefix / "bin/tfss"
+package = prefix / "lib/node_modules/@knowledge-forge-ai/theme-forge-solar-sail"
+fixture = package / "examples/forge-console.theme.json"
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
+    assert p.returncode == expected, (p.returncode, p.stdout, p.stderr)
+    return p.stdout
+
+
+assert version in run("--version")
+assert "compile" in run("--help")
+with tempfile.TemporaryDirectory() as td:
+    work = Path(td)
+    result = json.loads(run("validate", fixture, "--json"))
+    assert result["status"] == "success" and result["valid"] is True
+    outputs = []
+    for name in ("first", "second"):
+        dest = work / name
+        result = json.loads(run("compile", fixture, "--out", dest, "--json"))
+        css = (dest / "theme.css").read_bytes()
+        assert b"@theme inline" in css
+        assert b"--color-background:" in css and b"--color-primary:" in css
+        assert hashlib.sha256(css).hexdigest() == result["outputDigest"]
+        outputs.append(css)
+    assert outputs[0] == outputs[1], "compilation was not deterministic"
+    bad = work / "invalid.json"
+    bad.write_text("{}\n")
+    result = json.loads(run("validate", bad, "--json", expected=1))
+    assert result["valid"] is False and result["errors"]
+print("Solar Sail: version, help, validation, deterministic CSS and invalid input passed")
