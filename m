From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whois: drop
Date: Sat, 14 Nov 2026 07:20:08 +0000
Message-ID: <587996.patch.c2ad6df3fa36@nixpkgs.nixlore.dev>
In-Reply-To: <587996@nixpkgs.nixlore.dev>
References: <587996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587996/commits/c2ad6df3fa36a5df772c4e623f023c4c877fe155
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 .../python-modules/whois/default.nix          | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/whois/default.nix

diff --git a/pkgs/development/python-modules/whois/default.nix b/pkgs/development/python-modules/whois/default.nix
deleted file mode 100644
index abbf69819133..000000000000
--- a/pkgs/development/python-modules/whois/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  inetutils,
-}:
-
-buildPythonPackage rec {
-  pname = "whois";
-  version = "0.99.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "DannyCork";
-    repo = "python-whois";
-    tag = version;
-    hash = "sha256-uKAqpxb72fo0DiaChuJvDizq0z/oFSDHWJuK4vuYIzo=";
-  };
-
-  nativeBuildInputs = [ hatchling ];
-
-  propagatedBuildInputs = [
-    # whois is needed
-    inetutils
-  ];
-
-  # Tests require network access
-  doCheck = false;
-
-  pythonImportsCheck = [ "whois" ];
-
-  meta = {
-    description = "Python module/library for retrieving WHOIS information";
-    homepage = "https://github.com/DannyCork/python-whois/";
-    changelog = "https://github.com/DannyCork/python-whois/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2f9d998e74f6..34c29c50f55c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -865,6 +865,7 @@ mapAliases {
   WazeRouteCalculator = throw "'WazeRouteCalculator' has been renamed to/replaced by 'wazeroutecalculator'"; # Converted to throw 2025-10-29
   websocket_client = throw "'websocket_client' has been renamed to/replaced by 'websocket-client'"; # Converted to throw 2025-10-29
   wgnlpy = throw "'wgnlpy' has been removed, as the upstream repository was unmaintained for several years"; # Converted to throw 2025-11-24
+  whois = throw "'whois' has been removed because it is no longer supported upstream. Consider using whoisdomain instead."; # Added 2026-11-14
   worldengine = throw "worldengine has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   WSME = throw "'WSME' has been renamed to/replaced by 'wsme'"; # Converted to throw 2025-10-29
   wxPython_4_2 = throw "'wxPython_4_2' has been renamed to/replaced by 'wxpython'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5485e4e79248..62029174486c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22915,8 +22915,6 @@ self: super: with self; {
 
   whodap = callPackage ../development/python-modules/whodap { };
 
-  whois = callPackage ../development/python-modules/whois { };
-
   whois-api = callPackage ../development/python-modules/whois-api { };
 
   whoisdomain = callPackage ../development/python-modules/whoisdomain { };
