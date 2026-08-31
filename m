From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/openinterpreter: reinit at 0.0.40
Date: Mon, 31 Aug 2026 16:51:19 +0000
Message-ID: <558470.patch.a06710c80a3f@nixpkgs.nixlore.dev>
In-Reply-To: <558470@nixpkgs.nixlore.dev>
References: <558470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558470/commits/a06710c80a3f34442909b08b50f8388c8a4d8ca4
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-interpreter/package.nix  |  78 +++++++++++
 .../open-interpreter/default.nix              | 123 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 pkgs/top-level/python-packages.nix            |   2 -
 4 files changed, 78 insertions(+), 127 deletions(-)
 create mode 100644 pkgs/by-name/op/open-interpreter/package.nix
 delete mode 100644 pkgs/development/python-modules/open-interpreter/default.nix

diff --git a/pkgs/by-name/op/open-interpreter/package.nix b/pkgs/by-name/op/open-interpreter/package.nix
new file mode 100644
index 000000000000..27144414650b
--- /dev/null
+++ b/pkgs/by-name/op/open-interpreter/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+}:
+
+let
+  version = "0.0.40";
+
+  systemMap = {
+    "x86_64-linux" = {
+      filename = "open-interpreter-package-x86_64-unknown-linux-musl.tar.gz";
+      hash = "sha256-OEDGd/saB0Z/r8bTTQb3IAQQ4fHE8vqBTsTdfkcJczM=";
+    };
+    "aarch64-linux" = {
+      filename = "open-interpreter-package-aarch64-unknown-linux-musl.tar.gz";
+      hash = "sha256-eGNkSpm5pwqF07VYdFVntVxe1UAv/EGrLdh2ZnMALug=";
+    };
+    "x86_64-darwin" = {
+      filename = "open-interpreter-package-x86_64-apple-darwin.tar.gz";
+      hash = "sha256-d6odpO5Fd4GGVq663wey4fZCfUNn0N9AD5APmSDry8g=";
+    };
+    "aarch64-darwin" = {
+      filename = "open-interpreter-package-aarch64-apple-darwin.tar.gz";
+      hash = "sha256-qMKnCaOOR1GSDttsFgo4jXRk4gjNPpVkq9Ph3Wmp+Dc=";
+    };
+  };
+
+  sysAttrs =
+    systemMap.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system architecture: ${stdenv.hostPlatform.system}");
+
+in
+stdenv.mkDerivation rec {
+  pname = "open-interpreter";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/openinterpreter/openinterpreter/releases/download/rust-v${version}/${sysAttrs.filename}";
+    hash = sysAttrs.hash;
+  };
+
+  sourceRoot = ".";
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/libexec/open-interpreter
+
+    find . -mindepth 1 -maxdepth 1 ! -name "$out" -exec cp -r {} $out/libexec/open-interpreter/ \;
+
+    chmod +x $out/libexec/open-interpreter/bin/* 2>/dev/null || true
+    chmod +x $out/libexec/open-interpreter/codex-path/rg 2>/dev/null || true
+
+    makeWrapper $out/libexec/open-interpreter/bin/interpreter $out/bin/interpreter
+    makeWrapper $out/libexec/open-interpreter/bin/interpreter $out/bin/i
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "The open-source terminal agent built for low-cost models";
+    homepage = "https://github.com/openinterpreter/openinterpreter";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ _2hexed ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = "interpreter";
+  };
+}
diff --git a/pkgs/development/python-modules/open-interpreter/default.nix b/pkgs/development/python-modules/open-interpreter/default.nix
deleted file mode 100644
index 64776246e6a3..000000000000
--- a/pkgs/development/python-modules/open-interpreter/default.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  poetry-core,
-
-  anthropic,
-  astor,
-  fastapi,
-  google-generativeai,
-  html2image,
-  html2text,
-  inquirer,
-  ipykernel,
-  jupyter-client,
-  litellm,
-  matplotlib,
-  platformdirs,
-  psutil,
-  pyautogui,
-  pydantic,
-  pyperclip,
-  pyyaml,
-  rich,
-  selenium,
-  send2trash,
-  setuptools,
-  shortuuid,
-  six,
-  starlette,
-  tiktoken,
-  tokentrim,
-  toml,
-  typer,
-  uvicorn,
-  webdriver-manager,
-  wget,
-  yaspin,
-
-  nltk,
-}:
-
-buildPythonPackage rec {
-  pname = "open-interpreter";
-  version = "0.4.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "openinterpreter";
-    repo = "openinterpreter";
-    tag = "v${version}";
-    hash = "sha256-fogCcWAhcrCrrcV0q4oKttkf/GeJaJSZnbgiFxvySs8=";
-  };
-
-  pythonRemoveDeps = [ "git-python" ];
-
-  pythonRelaxDeps = [
-    "anthropic"
-    "google-generativeai"
-    "html2text"
-    "psutil"
-    "rich"
-    "starlette"
-    "tiktoken"
-    "typer"
-    "yaspin"
-  ];
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    anthropic
-    astor
-    fastapi
-    google-generativeai
-    html2image
-    html2text
-    inquirer
-    ipykernel
-    jupyter-client
-    litellm
-    matplotlib
-    platformdirs
-    psutil
-    pyautogui
-    pydantic
-    pyperclip
-    pyyaml
-    rich
-    selenium
-    send2trash
-    setuptools
-    shortuuid
-    six
-    starlette
-    tiktoken
-    tokentrim
-    toml
-    typer
-    uvicorn
-    webdriver-manager
-    wget
-    yaspin
-
-    # marked optional in pyproject.toml but still required?
-    nltk
-  ];
-
-  pythonImportsCheck = [ "interpreter" ];
-
-  # Most tests required network access
-  doCheck = false;
-
-  meta = {
-    broken = true;
-    description = "OpenAI's Code Interpreter in your terminal, running locally";
-    homepage = "https://github.com/openinterpreter/openinterpreter";
-    license = lib.licenses.mit;
-    changelog = "https://github.com/openinterpreter/openinterpreter/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ happysalada ];
-    mainProgram = "interpreter";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22cfe067e556..ac3a4a2439c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2577,8 +2577,6 @@ with pkgs;
 
   ophcrack-cli = ophcrack.override { enableGui = false; };
 
-  open-interpreter = with python3Packages; toPythonApplication open-interpreter;
-
   openntpd_nixos = openntpd.override {
     privsepUser = "ntp";
     privsepPath = "/var/empty";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9fc235e87a89..04a82da14c48 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12471,8 +12471,6 @@ self: super: with self; {
 
   open-hypergraphs = callPackage ../development/python-modules/open-hypergraphs { };
 
-  open-interpreter = callPackage ../development/python-modules/open-interpreter { };
-
   open-meteo = callPackage ../development/python-modules/open-meteo { };
 
   openai = callPackage ../development/python-modules/openai { };
