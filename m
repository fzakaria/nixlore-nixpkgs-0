From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.asyncstdlib-fw: drop
Date: Tue, 09 Jun 2026 23:44:49 +0000
Message-ID: <530131.patch.63f3e41fd249@nixpkgs.nixlore.dev>
In-Reply-To: <530131@nixpkgs.nixlore.dev>
References: <530131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530131/commits/63f3e41fd2491ab0fa3a6007aa351af7f920da4c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncstdlib-fw/default.nix | 38 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/asyncstdlib-fw/default.nix

diff --git a/pkgs/development/python-modules/asyncstdlib-fw/default.nix b/pkgs/development/python-modules/asyncstdlib-fw/default.nix
deleted file mode 100644
index 2ffad097191a..000000000000
--- a/pkgs/development/python-modules/asyncstdlib-fw/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-
-  # build-system
-  pdm-backend,
-}:
-
-buildPythonPackage rec {
-  pname = "asyncstdlib-fw";
-  version = "3.13.2";
-  pyproject = true;
-
-  # Not available from any repo
-  src = fetchPypi {
-    pname = "asyncstdlib_fw";
-    inherit version;
-    hash = "sha256-Ua0JTCBMWTbDBA84wy/W1UmzkcmA8h8foJW2X7aAah8=";
-  };
-
-  build-system = [
-    pdm-backend
-  ];
-
-  doCheck = false; # no tests supplied
-
-  pythonImportsCheck = [
-    "asyncstdlib"
-  ];
-
-  meta = {
-    description = "Fork of asyncstdlib that work with fireworks-ai";
-    homepage = "https://pypi.org/project/asyncstdlib-fw/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sarahec ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6163988c63f0..bc2ca2fbf3c8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -96,6 +96,7 @@ mapAliases {
   async_generator = throw "'async_generator' has been renamed to/replaced by 'async-generator'"; # Converted to throw 2025-10-29
   async_stagger = throw "'async_stagger' has been renamed to/replaced by 'async-stagger'"; # Converted to throw 2025-10-29
   asyncio-nats-client = throw "'asyncio-nats-client' has been renamed to/replaced by 'nats-py'"; # Converted to throw 2025-10-29
+  asyncstdlib-fw = throw "'asyncstdlib-fw' has been removed as it is not longer required by fireworks-ai"; # Added 2026-06-09
   atsim_potentials = throw "'atsim_potentials' has been renamed to/replaced by 'atsim-potentials'"; # Converted to throw 2025-10-29
   aubio = throw "'aubio' only direct user LedFX switched to a fork named 'aubio-ledfx', hence the aubio package has been replaced."; # Added 2026-04-20
   audio-metadata = throw "'audio-metadata' has been removed as it's unmaintained since 2020"; # Added 2026-03-12
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0af660bc2b5e..8f7a5757e3d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1180,8 +1180,6 @@ self: super: with self; {
 
   asyncstdlib = callPackage ../development/python-modules/asyncstdlib { };
 
-  asyncstdlib-fw = callPackage ../development/python-modules/asyncstdlib-fw { };
-
   asynctest = callPackage ../development/python-modules/asynctest { };
 
   asyncua = callPackage ../development/python-modules/asyncua { };
