From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] python3Packages.unicorn-angr: remove
Date: Thu, 20 Aug 2026 23:03:16 +0000
Message-ID: <554851.patch.bd2b89bf2c9a@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/bd2b89bf2c9a5324e40030f0d30ca34dcd46fb91
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Angr now uses the upstream Unicorn Python bindings.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/unicorn-angr/default.nix   | 59 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 --
 3 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/development/python-modules/unicorn-angr/default.nix

diff --git a/pkgs/development/python-modules/unicorn-angr/default.nix b/pkgs/development/python-modules/unicorn-angr/default.nix
deleted file mode 100644
index 92e5c9382009..000000000000
--- a/pkgs/development/python-modules/unicorn-angr/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  distutils,
-  setuptools,
-  unicorn-angr,
-}:
-
-buildPythonPackage rec {
-  pname = "unicorn-angr";
-  version = lib.getVersion unicorn-angr;
-  pyproject = true;
-
-  src = unicorn-angr.src;
-
-  sourceRoot = "${src.name}/bindings/python";
-
-  prePatch = ''
-    ln -s ${unicorn-angr}/lib/libunicorn.* prebuilt/
-  '';
-
-  # Needed on non-x86 linux
-  setupPyBuildFlags =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      "--plat-name"
-      "linux"
-    ]
-    # aarch64 only available from MacOS SDK 11 onwards, so fix the version tag.
-    # otherwise, bdist_wheel may detect "macosx_10_6_arm64" which doesn't make sense.
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-      "--plat-name"
-      "macosx_11_0"
-    ];
-
-  build-system = [
-    distutils
-    setuptools
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    mv unicorn unicorn.hidden
-    patchShebangs sample_*.py shellcode.py
-    sh -e sample_all.sh
-
-    runHook postCheck
-  '';
-
-  pythonImportsCheck = [ "unicorn" ];
-
-  meta = {
-    description = "Python bindings for Unicorn CPU emulator engine";
-    homepage = "https://www.unicorn-engine.org/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 669da03f7057..1f530c128137 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -806,6 +806,7 @@ mapAliases {
   uefi-firmware-parser = uefi-firmware; # Added 2026-08-19
   ufoLib2 = throw "'ufoLib2' has been renamed to/replaced by 'ufolib2'"; # Converted to throw 2025-10-29
   unicode-slugify = throw "'unicode-slugify' has been removed becaues it was broken and unmaintained. Consider using 'python-slugify' instead."; # added 2025-10-05
+  unicorn-angr = throw "'unicorn-angr' has been removed as angr now uses upstream unicorn"; # Added 2026-08-20
   unicurses = lib.warnOnInstantiate "'unicurses' has been renamed to 'uni-curses'" uni-curses; # Added 2026-07-22
   unifi = throw "'unifi' has been removed as upstream was archived in 2017"; # Added 2025-08-25
   unifiled = throw "'unifiled' has been removed because Home Assistant dropped the integration"; # Added 2026-06-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aff6379ac0b1..4348350ca63a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22047,10 +22047,6 @@ self: super: with self; {
 
   unicorn = callPackage ../development/python-modules/unicorn { inherit (pkgs) unicorn; };
 
-  unicorn-angr = callPackage ../development/python-modules/unicorn-angr {
-    inherit (pkgs) unicorn-angr;
-  };
-
   unicrypto = callPackage ../development/python-modules/unicrypto { };
 
   unidata-blocks = callPackage ../development/python-modules/unidata-blocks { };
