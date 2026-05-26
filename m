From: "conao3" <conao3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webwright: init at 0.1.0-unstable-2026-05-12
Date: Tue, 26 May 2026 04:51:31 +0000
Message-ID: <524310.patch.b92a61707c31@nixpkgs.nixlore.dev>
In-Reply-To: <524310@nixpkgs.nixlore.dev>
References: <524310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524310/commits/b92a61707c314755a4bd935052058e0a6e9da744
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-4-7[1m]
---
 pkgs/by-name/we/webwright/package.nix | 66 +++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/we/webwright/package.nix

diff --git a/pkgs/by-name/we/webwright/package.nix b/pkgs/by-name/we/webwright/package.nix
new file mode 100644
index 000000000000..a8cd91d994d7
--- /dev/null
+++ b/pkgs/by-name/we/webwright/package.nix
@@ -0,0 +1,66 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "webwright";
+  version = "0.1.0-unstable-2026-05-12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "Webwright";
+    rev = "1236f4d31186610d23badd997917f86712fe8bed";
+    hash = "sha256-aWLaY890Tu7NGGUTvZUW0S/qwNIxWrIhun4hcIY0nik=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    httpx
+    jinja2
+    pydantic
+    pyyaml
+    rich
+    typer
+    playwright
+    python-dotenv
+    platformdirs
+  ];
+
+  pythonImportsCheck = [ "webwright" ];
+
+  preInstallCheck = ''
+    # webwright/__init__.py creates a global config directory at import
+    # time (`user_config_dir("mini-swe-webagent")` by default), which
+    # fails in the Nix sandbox where HOME is /homeless-shelter.
+    # MSWEBA_GLOBAL_CONFIG_DIR overrides that path.
+    export MSWEBA_GLOBAL_CONFIG_DIR=$TMPDIR/webwright-config
+  '';
+
+  meta = {
+    description = "SWE-style browser agent framework that turns coding models into web agents";
+    longDescription = ''
+      Webwright is a lightweight harness that gives an LLM a terminal in which
+      it can launch and inspect Playwright-controlled browser sessions to
+      complete long-horizon web tasks. The agent loop is intentionally minimal
+      (~1.5k LoC across the core, the Playwright environment, and the CLI),
+      with pluggable OpenAI / Anthropic / OpenRouter backends and no hidden
+      orchestration layer.
+    '';
+    homepage = "https://github.com/microsoft/Webwright";
+    changelog = "https://github.com/microsoft/Webwright/blob/main/README.md#-news";
+    license = lib.licenses.mit;
+    mainProgram = "webwright";
+    maintainers = with lib.maintainers; [ conao3 ];
+    platforms = lib.platforms.unix;
+  };
+}
