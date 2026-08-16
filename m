From: "Philip White" <pmw@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kirocrew: init at 0.11.2
Date: Sun, 16 Aug 2026 17:10:38 +0000
Message-ID: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
In-Reply-To: <553381@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381/commits/ca17ae732692f285495fb1945cd0edac2a564c71
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is named `kirocrew` because that's consistent both with Homebrew
and with the main program name.

Tested on Linux x86_64, Linux aarch64, and Darwin aarch64.

Assisted-by: Claude Opus 4.8, GLM 5, and GLM 5.2
---
 pkgs/by-name/ki/kirocrew/frontend.nix |  30 +++++
 pkgs/by-name/ki/kirocrew/package.nix  | 152 ++++++++++++++++++++++++++
 2 files changed, 182 insertions(+)
 create mode 100644 pkgs/by-name/ki/kirocrew/frontend.nix
 create mode 100644 pkgs/by-name/ki/kirocrew/package.nix

diff --git a/pkgs/by-name/ki/kirocrew/frontend.nix b/pkgs/by-name/ki/kirocrew/frontend.nix
new file mode 100644
index 000000000000..a2aaee0725dd
--- /dev/null
+++ b/pkgs/by-name/ki/kirocrew/frontend.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildNpmPackage,
+  nodejs_22,
+  kirocrew,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "kirocrew-frontend";
+  inherit (kirocrew) version src;
+
+  sourceRoot = "${finalAttrs.src.name}/website";
+
+  nodejs = nodejs_22;
+
+  npmDepsHash = "sha256-gcG8pYQnBied9VR6ChCndli/F1iAcnWyhZu9Pu9QMI4=";
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Web dashboard SPA for Kiro Crew (React + TypeScript + Vite)";
+    inherit (kirocrew.meta) homepage license platforms;
+  };
+})
diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
new file mode 100644
index 000000000000..a53772fd058d
--- /dev/null
+++ b/pkgs/by-name/ki/kirocrew/package.nix
@@ -0,0 +1,152 @@
+{
+  lib,
+  stdenv,
+  python3,
+  fetchFromGitHub,
+  callPackage,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "kirocrew";
+  version = "0.11.2";
+
+  src = fetchFromGitHub {
+    owner = "kirodotdev";
+    repo = "KiroCrew";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lNvpPz+oWsCfxBX3b/nGcGlYsSbYiGB5KrgRr2k5Jgs=";
+  };
+
+  pyproject = true;
+
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
+  dependencies =
+    with python3.pkgs;
+    [
+      aiohttp
+      yarl
+      multidict
+      slack-sdk
+      websockets
+      cron-descriptor
+      croniter
+      pathspec
+      jsonschema
+      markdown-it-py
+      numpy
+      snowballstemmer
+      tzdata
+      jinja2
+      typing-extensions
+      python-docx
+      pdfplumber
+      defusedxml
+      qrcode
+      openpyxl
+      cryptography
+      requests
+      pyyaml
+      opentelemetry-api
+      opentelemetry-sdk
+      uv # PPTX Maker provisions its engine into a uv-managed venv
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      truststore
+    ]
+    ++ qrcode.optional-dependencies.pil;
+
+  # We do not need pysqlite3-binary, because the stdlib sqlite3 works because FTS5 is enabled unconditionally.
+  # rjieba is not in nixpkgs. kirocrew imports it lazily and, when it is missing,
+  # falls back to per-character segmentation for Chinese session search.
+  pythonRemoveDeps = [
+    "pysqlite3-binary"
+    "rjieba"
+  ];
+
+  pythonRelaxDeps = [
+    "websockets"
+    "cron-descriptor"
+    "croniter"
+    "cryptography"
+  ];
+
+  # Stage the built dashboard into the tree where upstream expects it
+  preBuild = ''
+    rm -rf src/kiro_crew/static/dist
+    mkdir -p src/kiro_crew/static
+    cp -r ${finalAttrs.passthru.frontend} src/kiro_crew/static/dist
+  '';
+
+  postInstall =
+    let
+      sandboxDefault = if stdenv.hostPlatform.isLinux then "off" else "auto";
+    in
+    ''
+      substituteInPlace $out/${python3.sitePackages}/kiro_crew/config/sections_agent.py \
+        --replace-fail \
+        'sandbox: str = field(${"\n"}        default="auto",' \
+        'sandbox: str = field(${"\n"}        default="${sandboxDefault}",'
+    '';
+
+  pythonImportsCheck = [ "kiro_crew" ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+  # kirocrew requires to be able to write to the home directory on startup
+  preVersionCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+  versionCheckKeepEnvironment = [ "HOME" ];
+  __structuredAttrs = true;
+
+  passthru = {
+    frontend = callPackage ./frontend.nix { kirocrew = finalAttrs.finalPackage; };
+    optional-dependencies = with python3.pkgs; {
+      voice = [
+        boto3
+        # amazon-transcribe not yet available in nixpkgs
+      ];
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        # kirocrew has some releases with "-insider" in the name; skip them.
+        "--use-github-releases"
+        "--subpackage=frontend"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Persistent, open source development workspace that remembers your context";
+    longDescription = ''
+      Kiro Crew is the persistent, open source development workspace that
+      remembers your context, learns how you work, and coordinates across your
+      unique tools and workflows, so you come back to progress instead of
+      another workflow to restart.
+
+      Kiro Crew reaches an LLM through an agent harness that it drives over
+      the Agent Client Protocol (ACP). This package includes no harness;
+      install one separately and sign in to it. The default harness is Kiro,
+      which needs kiro-cli on PATH (set KIROCREW_KIRO_BIN to point at a
+      specific binary). Claude Code, Codex, OpenCode, Pi, goose and DeepSeek
+      can be chosen instead during first-run setup. Kiro Crew only detects
+      harnesses; it never installs or authenticates them on your behalf.
+    '';
+    homepage = "https://kiro.dev/crew/";
+    changelog = "https://github.com/kirodotdev/KiroCrew/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    # The source tree ships prebuilt native libraries for the vendored
+    # llama-cpp-python runtime (src/kiro_crew/_vendor/llama_cpp_libs/*).
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      jamesward
+      pmw
+    ];
+    mainProgram = "kirocrew";
+  };
+})
