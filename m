From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-dateutil: alias to types-python-dateutil
Date: Thu, 19 Nov 2026 10:40:54 +0000
Message-ID: <590335.patch.44acf5bf89ab@nixpkgs.nixlore.dev>
In-Reply-To: <590335@nixpkgs.nixlore.dev>
References: <590335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590335/commits/44acf5bf89abd0e2f0eff8dc83147bf33e9754f4
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/types-dateutil/default.nix | 29 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/types-dateutil/default.nix

diff --git a/pkgs/development/python-modules/types-dateutil/default.nix b/pkgs/development/python-modules/types-dateutil/default.nix
deleted file mode 100644
index e5129c0c8907..000000000000
--- a/pkgs/development/python-modules/types-dateutil/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "types-dateutil";
-  version = "2.9.0.20241003";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "types-python-dateutil";
-    inherit version;
-    hash = "sha256-WMuFRJsqVtZoTkGu77TEKAYxJGoNoacZvb5vP7AxdEY=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  pythonImportsCheck = [ "dateutil-stubs" ];
-
-  meta = {
-    description = "Typing stubs for python-dateutil";
-    homepage = "https://github.com/python/typeshed";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ milibopp ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1bb8e1e7d05d..e5d475151614 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -846,6 +846,7 @@ mapAliases {
   typed-ast = throw "typed-ast was removed because it went end of life in July 2023"; # added 2025-05-24
   typedmonarchmoney = throw "'typedmonarchmoney' was removed because Home Assistant switched to 'monarchmoneycommunity'"; # added 2026-08-05
   typer-slim = warnAlias "typer-slim was an alias package of typer that only depended on it and has been removed." typer; # added 2026-02-16
+  types-dateutil = types-python-dateutil; # Added 2026-11-19
   types-typed-ast = throw "types-typed-ast was removed because so was typed-ast"; # added 2025-05-24
   typesentry = throw "typesentry was removed because it was broken and unmaintained"; # added 2026-02-02
   typesystem = throw "'typesystem' has been removed as it was broken, unmaintained, and archived upstream"; # Added 2025-11-27
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e9c78145011..14e28dde9f6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22105,8 +22105,6 @@ self: super: with self; {
 
   types-dataclasses = callPackage ../development/python-modules/types-dataclasses { };
 
-  types-dateutil = callPackage ../development/python-modules/types-dateutil { };
-
   types-decorator = callPackage ../development/python-modules/types-decorator { };
 
   types-deprecated = callPackage ../development/python-modules/types-deprecated { };
