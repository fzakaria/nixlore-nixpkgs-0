From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.wgnlpy: drop
Date: Sun, 23 Nov 2025 22:34:08 +0000
Message-ID: <464402.patch.49c2e65881dc@nixpkgs.nixlore.dev>
In-Reply-To: <464402@nixpkgs.nixlore.dev>
References: <464402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464402/commits/49c2e65881dc8ddd1e92fce020652b05210274c7
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has been unmaintained for four years and is no longer needed for ifstate, which was the only known use case.
---
 .../python-modules/wgnlpy/default.nix         | 52 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/development/python-modules/wgnlpy/default.nix

diff --git a/pkgs/development/python-modules/wgnlpy/default.nix b/pkgs/development/python-modules/wgnlpy/default.nix
deleted file mode 100644
index 2865888d2800..000000000000
--- a/pkgs/development/python-modules/wgnlpy/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  setuptools,
-  cryptography,
-  pyroute2,
-}:
-
-buildPythonPackage rec {
-  pname = "wgnlpy";
-  version = "0.1.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ArgosyLabs";
-    repo = "wgnlpy";
-    rev = "v${version}";
-    hash = "sha256-5XAfBiKx4SqouA57PxmaCb0ea7mT2VeUI1tgnQE/ZwQ=";
-  };
-
-  patches = [
-    # see https://gitlab.alpinelinux.org/alpine/aports/-/merge_requests/83019
-    # Required for ifstate
-    # Upstream Issue/PR: https://github.com/ArgosyLabs/wgnlpy/pull/5
-    (fetchpatch {
-      url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/1f78a31dc3e8d7ffd4ff4b8c32fabc3ad0265ae2/community/py3-wgnlpy/0001-fix-exception-when-WGPEER_A_LAST_HANDSHAKE_TIME-is-N.patch";
-      hash = "sha256-MO5MMDXnaCPdakMlxCkiCBCDCiTFdG3V66l+AKb95X4=";
-    })
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    cryptography
-    pyroute2
-  ];
-
-  pythonImportsCheck = [
-    "wgnlpy"
-    "wgnlpy.nlas"
-  ];
-
-  meta = {
-    description = "Netlink connector to WireGuard";
-    homepage = "https://github.com/ArgosyLabs/wgnlpy";
-    license = with lib.licenses; [ mit ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ marcel ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ada61035c432..cafa518bf45c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -485,6 +485,7 @@ mapAliases {
   Wand = throw "'Wand' has been renamed to/replaced by 'wand'"; # Converted to throw 2025-10-29
   WazeRouteCalculator = throw "'WazeRouteCalculator' has been renamed to/replaced by 'wazeroutecalculator'"; # Converted to throw 2025-10-29
   websocket_client = throw "'websocket_client' has been renamed to/replaced by 'websocket-client'"; # Converted to throw 2025-10-29
+  wgnlpy = throw "'wgnlpy' has been removed, as the upstream repository was unmaintained for several years"; # Converted to throw 2025-11-24
   worldengine = throw "worldengine has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   WSME = throw "'WSME' has been renamed to/replaced by 'wsme'"; # Converted to throw 2025-10-29
   wxPython_4_2 = throw "'wxPython_4_2' has been renamed to/replaced by 'wxpython'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e47ec76190a..9afa326ef25d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20360,8 +20360,6 @@ self: super: with self; {
 
   wget = callPackage ../development/python-modules/wget { };
 
-  wgnlpy = callPackage ../development/python-modules/wgnlpy { };
-
   wgpu-py = callPackage ../development/python-modules/wgpu-py { };
 
   whatthepatch = callPackage ../development/python-modules/whatthepatch { };
