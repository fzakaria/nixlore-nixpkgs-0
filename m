From: "Samuel Lair" <lair001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apgr: init at 0.13.1
Date: Tue, 08 Dec 2026 22:44:38 +0000
Message-ID: <599612.patch.a55f2d3de255@nixpkgs.nixlore.dev>
In-Reply-To: <599612@nixpkgs.nixlore.dev>
References: <599612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599612/commits/a55f2d3de255439fc23e7ce8c529962a639bf83e
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ap/apgr/package.nix   | 93 ++++++++++++++++++++++++++++++
 pkgs/by-name/ap/apgr/smoke-test.py | 78 +++++++++++++++++++++++++
 2 files changed, 171 insertions(+)
 create mode 100644 pkgs/by-name/ap/apgr/package.nix
 create mode 100644 pkgs/by-name/ap/apgr/smoke-test.py

diff --git a/pkgs/by-name/ap/apgr/package.nix b/pkgs/by-name/ap/apgr/package.nix
new file mode 100644
index 000000000000..0de8f2652516
--- /dev/null
+++ b/pkgs/by-name/ap/apgr/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  makeWrapper,
+  python3,
+  runCommand,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "apgr";
+  version = "0.13.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Knowledge-Forge-AI";
+    repo = "agentic-praxis-grimoire";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i11ES/D7TzEJBXUQCIPAKij5QDmaLOHohaIr3GAZTLc=";
+  };
+
+  # The module has no dependencies.
+  vendorHash = null;
+
+  subPackages = [ "cmd/apgr" ];
+
+  # Separate nested modules used as fixtures; upstream's `go test ./...`
+  # does not descend into them either.
+  excludedPackages = [ "testing/fixtures/context-eval" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-X github.com/Knowledge-Forge-AI/agentic-praxis-grimoire/internal/buildinfo.Version=${finalAttrs.version}"
+  ];
+
+  # Upstream stamps the SHA-256 of the skill metadata corpus the binary embeds.
+  preBuild = ''
+    corpus=$(sha256sum src/agentic_praxis_grimoire/resources/skill-metadata.json | cut -d' ' -f1)
+    ldflags+=("-X github.com/Knowledge-Forge-AI/agentic-praxis-grimoire/internal/buildinfo.CorpusFingerprint=$corpus")
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # Parity tests compare against upstream's Python reference scripts.
+  nativeCheckInputs = [
+    git
+    python3
+  ];
+
+  # Run the whole module's tests, not only the built subpackage. Upstream's
+  # tests expect an unstamped build, so drop the release ldflags for them.
+  # Some tests build scratch consumer modules with `go` through local
+  # replace directives; they must not inherit -mod=vendor.
+  preCheck = ''
+    unset subPackages
+    ldflags=()
+    export GOFLAGS="''${GOFLAGS//-mod=vendor/}"
+    export HOME="$TMPDIR"
+  '';
+
+  # Repository history analysis runs git. Suffixing keeps a git the user
+  # already has on PATH in front of this one.
+  postInstall = ''
+    wrapProgram $out/bin/apgr --suffix PATH : ${lib.makeBinPath [ git ]}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.smoke = runCommand "${finalAttrs.pname}-smoke-test" { nativeBuildInputs = [ git ]; } ''
+      export HOME="$TMPDIR"
+      ${lib.getExe python3} ${./smoke-test.py} ${finalAttrs.finalPackage} ${finalAttrs.version}
+      touch "$out"
+    '';
+  };
+
+  meta = {
+    description = "Agentic Praxis Grimoire CLI for skill discovery, repository checks and reports";
+    homepage = "https://github.com/Knowledge-Forge-AI/agentic-praxis-grimoire";
+    changelog = "https://github.com/Knowledge-Forge-AI/agentic-praxis-grimoire/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ lair001 ];
+    mainProgram = "apgr";
+  };
+})
diff --git a/pkgs/by-name/ap/apgr/smoke-test.py b/pkgs/by-name/ap/apgr/smoke-test.py
new file mode 100644
index 000000000000..f64fb5d9689d
--- /dev/null
+++ b/pkgs/by-name/ap/apgr/smoke-test.py
@@ -0,0 +1,78 @@
+"""Exercise the installed apgr offline, including its wrapped git."""
+
+import hashlib
+import json
+import os
+from pathlib import Path
+import subprocess
+import sys
+import tempfile
+
+prefix = Path(sys.argv[1])
+version = sys.argv[2]
+cli = prefix / "bin/apgr"
+
+
+def run(*args, env=None, expected=0):
+    p = subprocess.run(
+        [str(cli), *map(str, args)],
+        input="",
+        text=True,
+        capture_output=True,
+        timeout=120,
+        env=env,
+    )
+    assert p.returncode == expected, (args, p.returncode, p.stdout, p.stderr)
+    return p.stdout
+
+
+def git(repo, *args):
+    subprocess.run(
+        ["git", "-C", str(repo), "-c", "user.name=nixpkgs", "-c", "user.email=nixpkgs@example.org", *args],
+        check=True,
+        capture_output=True,
+    )
+
+
+assert run("--version").strip() == f"apgr {version}"
+
+info = json.loads(run("build-info"))
+assert info["version"] == version, info
+assert info["corpus_fingerprint_verified"] is True, info
+
+skills = run("skills", "list").split()
+assert "python-language-profile" in skills, skills
+listed = json.loads(run("skills", "list", "--json"))
+assert len(listed) == len(skills), (len(listed), len(skills))
+
+with tempfile.TemporaryDirectory() as td:
+    work = Path(td).resolve()
+    repo = work / "repo"
+    repo.mkdir()
+    git(repo, "init", "-q")
+    (repo / "a.py").write_text("def f(x):\n    return x\n")
+    git(repo, "add", "a.py")
+    git(repo, "commit", "-qm", "one")
+    (repo / "a.py").write_text("def f(x):\n    if x:\n        return 1\n    return 2\n")
+    git(repo, "commit", "-qam", "two")
+
+    hotspots = json.loads(run("--repository", repo, "analyze", "hotspots", "--format", "json"))
+    paths = [entry["path"] for entry in hotspots["files"]]
+    assert paths == ["a.py"], paths
+
+    # With an empty PATH, apgr must still find git through its wrapper.
+    commit = subprocess.run(
+        ["git", "-C", str(repo), "rev-parse", "HEAD"], check=True, capture_output=True, text=True
+    ).stdout.strip()
+    status = work / "status.md"
+    status.write_text("# Smoke test\n")
+    outbox = work / "outbox"
+    outbox.mkdir()
+    isolated = {"HOME": str(work), "PATH": ""}
+    common = ["--apgr-home", work / "home", "--repository", repo, "--outbox-root", outbox, "--project", "repo"]
+    run(*common, "report", "show", "smoke", commit, status, "passed", "passed", env=isolated)
+    report = outbox / "repo/smoke/smoke.git.show.report.txt"
+    text = report.read_text()
+    assert f"GIT-SHOW-REPORT-{commit}" in text and "a.py" in text, text[:500]
+    assert "verified 1 record" in run(*common, "report", "verify", report, env=isolated)
+print("apgr: version, build-info, skills, hotspots and git report with verification passed")
