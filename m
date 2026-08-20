From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] python3Packages.libbs: remove
Date: Thu, 20 Aug 2026 23:03:03 +0000
Message-ID: <554851.patch.c9403e7fd96d@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/c9403e7fd96d57847283fcff81ed22b378f72e54
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binsync now uses declib. Leave a migration error because the Python module name changed.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/libbs/default.nix          | 84 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 86 deletions(-)
 delete mode 100644 pkgs/development/python-modules/libbs/default.nix

diff --git a/pkgs/development/python-modules/libbs/default.nix b/pkgs/development/python-modules/libbs/default.nix
deleted file mode 100644
index dc7b832bb670..000000000000
--- a/pkgs/development/python-modules/libbs/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  filelock,
-  networkx,
-  platformdirs,
-  ply,
-  prompt-toolkit,
-  psutil,
-  pycparser,
-  pyghidra,
-  pytestCheckHook,
-  setuptools,
-  toml,
-  tqdm,
-  writableTmpDirAsHomeHook,
-}:
-
-let
-  # Binary files from https://github.com/binsync/bs-artifacts (only used for testing and only here)
-  binaries = fetchFromGitHub {
-    owner = "binsync";
-    repo = "bs-artifacts";
-    tag = "514c2d6ef1875435c9d137bb5d99b6fc74063817";
-    hash = "sha256-P7+BTJgdC9W8cC/7xQduFYllF+0ds1dSlm59/BFvZ2g=";
-  };
-in
-buildPythonPackage (finalAttrs: {
-  pname = "libbs";
-  version = "3.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "binsync";
-    repo = "libbs";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Xe47JZPkbROHFlqc2o/htqvZWjknsv5KekJBqXA44O4=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    filelock
-    networkx
-    platformdirs
-    ply
-    prompt-toolkit
-    psutil
-    pycparser
-    pyghidra
-    toml
-    tqdm
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-  ];
-
-  # Place test binaries in place
-  preCheck = ''
-    export HOME=$TMPDIR
-    mkdir -p $HOME/bs-artifacts/binaries
-    cp -r ${binaries} $HOME/bs-artifacts/binaries
-    export TEST_BINARIES_DIR=$HOME/bs-artifacts/binaries
-  '';
-
-  pythonImportsCheck = [ "libbs" ];
-
-  disabledTests = [
-    "test_change_watcher_plugin_cli"
-    "test_ghidra_artifact_watchers"
-    "TestHeadlessInterfaces"
-  ];
-
-  meta = {
-    description = "Library for writing plugins in any decompiler: includes API lifting, common data formatting, and GUI abstraction";
-    homepage = "https://github.com/binsync/libbs";
-    changelog = "https://github.com/binsync/libbs/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ scoder12 ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3feb7a3a921b..b486f8141f1b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -381,6 +381,7 @@ mapAliases {
   ledger-agent = throw "ledger-agent has been removed because upstream dropped Ledger support"; # Added 2026-03-11
   ledger_agent = throw "ledger-agent has been removed because upstream dropped Ledger support"; # Added 2026-03-11
   libarcus = throw "'libarcus' has been removed, as it was unmaintained in nixpkgs"; # Added 2026-05-22
+  libbs = throw "'libbs' has been replaced by 'declib', which uses a different Python module name"; # Added 2026-08-20
   libclang = clang; # added 2026-06-18
   libgpiod = gpiod; # added 2026-03-30
   libpyfoscam = throw "libpyfoscam was removed because Home Assistant switched to libpyfoscamcgi"; # added 2025-07-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 832e7f8ee0f5..1643dbcb19c4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9628,8 +9628,6 @@ self: super: with self; {
 
   libasyncns = callPackage ../development/python-modules/libasyncns { inherit (pkgs) libasyncns; };
 
-  libbs = callPackage ../development/python-modules/libbs { };
-
   libcap_ng = callPackage (
     {
       python,
