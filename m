From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mallard-ducktype: remove
Date: Sat, 07 Nov 2026 19:20:01 +0000
Message-ID: <584650.patch.8520b083f978@nixpkgs.nixlore.dev>
In-Reply-To: <584650@nixpkgs.nixlore.dev>
References: <584650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584650/commits/8520b083f97849463ff83f976cb55e8ac6e2392e
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has been inactive since 2019 and the package is broken: it imports pkg_resources, which setuptools no longer ships. Nothing in nixpkgs uses it.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ma/mallard-ducktype/package.nix  |  4 --
 .../mallard-ducktype/default.nix              | 38 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 5 files changed, 2 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/ma/mallard-ducktype/package.nix
 delete mode 100644 pkgs/development/python-modules/mallard-ducktype/default.nix

diff --git a/pkgs/by-name/ma/mallard-ducktype/package.nix b/pkgs/by-name/ma/mallard-ducktype/package.nix
deleted file mode 100644
index 7a9f1f890e8f..000000000000
--- a/pkgs/by-name/ma/mallard-ducktype/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ python3 }:
-
-with python3.pkgs;
-toPythonApplication mallard-ducktype
diff --git a/pkgs/development/python-modules/mallard-ducktype/default.nix b/pkgs/development/python-modules/mallard-ducktype/default.nix
deleted file mode 100644
index 791ebaa42316..000000000000
--- a/pkgs/development/python-modules/mallard-ducktype/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "mallard-ducktype";
-  version = "1.0.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "projectmallard";
-    repo = "mallard-ducktype";
-    tag = version;
-    hash = "sha256-jHjzTBBRBh//bOrdnyCRmZRmpupgDaDRuZGAd75baco=";
-  };
-
-  build-system = [ setuptools ];
-
-  checkPhase = ''
-    runHook preCheck
-    pushd tests
-    ./runtests
-    popd
-    runHook postCheck
-  '';
-
-  pythonImportsCheck = [ "mallard" ];
-
-  meta = {
-    description = "Parser for the lightweight Ducktype syntax for Mallard";
-    homepage = "https://github.com/projectmallard/mallard-ducktype";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2d351f01132a..370de598fcd7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1769,6 +1769,7 @@ mapAliases {
   mailnag = throw "mailnag has been removed because it has been marked as broken since 2022."; # Added 2025-10-12
   mailnagWithPlugins = throw "mailnagWithPlugins has been removed because mailnag has been marked as broken since 2022."; # Added 2025-10-12
   makeOverridable = warnAlias "'makeOverridable' has been removed from pkgs, use `lib.makeOverridable` instead" lib.makeOverridable; # Added 2025-10-30
+  mallard-ducktype = throw "mallard-ducktype has been removed, as it has been unmaintained upstream since 2019 and is broken"; # Added 2026-11-07
   manaplus = throw "manaplus has been removed, as it was broken"; # Added 2025-08-25
   mangowc = mango; # Added 2026-06-23
   manrope = throw "'manrope' has been removed because its source has been pulled"; # Added 2025-12-20
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 66acc4e78ea8..860a4b403c32 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -417,6 +417,7 @@ mapAliases {
   mac_alias = throw "'mac_alias' has been renamed to/replaced by 'mac-alias'"; # Converted to throw 2025-10-29
   macropy = throw "macropy has been removed as it was broken since 2020"; # added 2025-10-04
   Mako = throw "'Mako' has been renamed to/replaced by 'mako'"; # Converted to throw 2025-10-29
+  mallard-ducktype = throw "mallard-ducktype has been removed, as it has been unmaintained upstream since 2019 and is broken"; # added 2026-11-07
   Markups = throw "'Markups' has been renamed to/replaced by 'markups'"; # Converted to throw 2025-10-29
   mathlibtools = throw "mathlibtools has been removed because the upstream repository was archived in 2023"; # added 2025-07-09
   matlink-gpapi = throw "'matlink-gpapi' has been removed as it was broken and unmaintained"; # Added 2025-11-09
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8eaadb59330e..0e817ae36258 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10546,8 +10546,6 @@ self: super: with self; {
 
   malduck = callPackage ../development/python-modules/malduck { };
 
-  mallard-ducktype = callPackage ../development/python-modules/mallard-ducktype { };
-
   mamba-ssm = callPackage ../development/python-modules/mamba-ssm { };
 
   mammoth = callPackage ../development/python-modules/mammoth { };
