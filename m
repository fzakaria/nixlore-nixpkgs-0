From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] http-prompt: drop
Date: Thu, 27 Nov 2025 01:27:44 +0000
Message-ID: <465451.patch.b4971de94e45@nixpkgs.nixlore.dev>
In-Reply-To: <465451@nixpkgs.nixlore.dev>
References: <465451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465451/commits/b4971de94e457cdcff660950b4aeb754967b4239
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http-prompt is broken [1] due to a dependency on an ancient version of
prompt-toolkit and the latest release was in March 2021 [2].

[1] https://hydra.nixos.org/build/313846008/nixlog/2
[2] https://github.com/httpie/http-prompt

(cherry picked from commit 21a69f50c759ee3fb6bd58444da5d1d8e7a54eeb)
---
 pkgs/by-name/ht/http-prompt/package.nix | 83 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 83 deletions(-)
 delete mode 100644 pkgs/by-name/ht/http-prompt/package.nix

diff --git a/pkgs/by-name/ht/http-prompt/package.nix b/pkgs/by-name/ht/http-prompt/package.nix
deleted file mode 100644
index 48277e40c773..000000000000
--- a/pkgs/by-name/ht/http-prompt/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-  httpie,
-  versionCheckHook,
-}:
-
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = _: super: {
-      prompt-toolkit = super.prompt-toolkit.overridePythonAttrs (old: rec {
-        version = "1.0.18";
-        src = old.src.override {
-          inherit version;
-          hash = "sha256-3U/KAsgGlJetkxotCZFMaw0bUBUc6Ha8Fb3kx0cJASY=";
-        };
-      });
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
-  pname = "http-prompt";
-  version = "2.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    tag = "v${version}";
-    repo = "http-prompt";
-    owner = "httpie";
-    hash = "sha256-e4GyuxCeXYNsnBXyjIJz1HqSrqTGan0N3wxUFS+Hvkw=";
-  };
-
-  build-system = [ python.pkgs.setuptools ];
-
-  dependencies = with python.pkgs; [
-    click
-    httpie
-    parsimonious
-    prompt-toolkit
-    pygments
-    six
-    pyyaml
-  ];
-
-  pythonImportsCheck = [ "http_prompt" ];
-
-  nativeCheckInputs = [
-    python.pkgs.mock
-    python.pkgs.pexpect
-    python.pkgs.pytest-cov-stub
-    python.pkgs.pytestCheckHook
-    versionCheckHook
-  ];
-
-  disabledTests = [
-    # require network access
-    "test_get_and_tee"
-    "test_get_image"
-    "test_get_querystring"
-    "test_post_form"
-    "test_post_json"
-    "test_spec_from_http"
-    "test_spec_from_http_only"
-    # executable path is hardcoded
-    "test_help"
-    "test_interaction"
-    "test_version"
-    "test_vi_mode"
-  ];
-
-  versionCheckProgramArg = "--version";
-
-  meta = {
-    description = "Interactive command-line HTTP client featuring autocomplete and syntax highlighting";
-    mainProgram = "http-prompt";
-    homepage = "https://github.com/eliangcs/http-prompt";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ matthiasbeyer ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 693e08e9cfb4..7558c898647f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -716,6 +716,7 @@ mapAliases {
   hostPlatform = warnAlias "'hostPlatform' has been renamed to/replaced by 'stdenv.hostPlatform'" stdenv.hostPlatform; # Converted to warning 2025-10-28
   hpmyroom = throw "hpmyroom has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
   hpp-fcl = throw "'hpp-fcl' has been renamed to/replaced by 'coal'"; # Converted to throw 2025-10-27
+  http-prompt = throw "'http-prompt' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-26
   hydra_unstable = throw "'hydra_unstable' has been renamed to/replaced by 'hydra'"; # Converted to throw 2025-10-27
   i3-gaps = throw "'i3-gaps' has been renamed to/replaced by 'i3'"; # Converted to throw 2025-10-27
   ibm-sw-tpm2 = throw "ibm-sw-tpm2 has been removed, as it was broken"; # Added 2025-08-25
