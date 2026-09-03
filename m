From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] open-interpreter: remove python
Date: Thu, 03 Sep 2026 11:01:21 +0000
Message-ID: <559493.patch.1ff60e116360@nixpkgs.nixlore.dev>
In-Reply-To: <559493@nixpkgs.nixlore.dev>
References: <559493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559493/commits/1ff60e116360163bfd97bba4ad4ac3810d576c30
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../open-interpreter/default.nix              | 123 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 4 files changed, 1 insertion(+), 127 deletions(-)
 delete mode 100644 pkgs/development/python-modules/open-interpreter/default.nix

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
index f654c50e5ced..6ec1155a8722 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2577,8 +2577,6 @@ with pkgs;
 
   ophcrack-cli = ophcrack.override { enableGui = false; };
 
-  open-interpreter = with python3Packages; toPythonApplication open-interpreter;
-
   openntpd_nixos = openntpd.override {
     privsepUser = "ntp";
     privsepPath = "/var/empty";
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2779c801ec9d..d1f217473f5f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -454,6 +454,7 @@ mapAliases {
   oauth = throw "oauth has been removed as it is unmaintained"; # added 2025-05-16
   objax = throw "objax has been removed because the upstream project was archived."; # Added 2025-10-04
   ocrmypdf_16 = throw "'ocrmypdf_16' was removed because paperless-ngx no longer uses it"; # Added 2026-07-23
+  open-interpreter = throw "'open-interpreter' has been removed because upstream rewrote it in Rust; use the top-level 'open-interpreter' instead"; # Added 2026-09-03
   openai-triton = throw "'openai-triton' has been renamed to/replaced by 'triton'"; # Converted to throw 2025-10-29
   openai-triton-bin = throw "'openai-triton-bin' has been renamed to/replaced by 'triton-bin'"; # Converted to throw 2025-10-29
   openai-triton-cuda = throw "'openai-triton-cuda' has been renamed to/replaced by 'triton-cuda'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 624cbb6d9c27..4c2795018b8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12475,8 +12475,6 @@ self: super: with self; {
 
   open-hypergraphs = callPackage ../development/python-modules/open-hypergraphs { };
 
-  open-interpreter = callPackage ../development/python-modules/open-interpreter { };
-
   open-meteo = callPackage ../development/python-modules/open-meteo { };
 
   openai = callPackage ../development/python-modules/openai { };
