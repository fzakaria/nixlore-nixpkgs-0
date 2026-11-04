From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spiderpy: drop
Date: Wed, 04 Nov 2026 06:12:06 +0000
Message-ID: <583013.patch.08cafb7a96f6@nixpkgs.nixlore.dev>
In-Reply-To: <583013@nixpkgs.nixlore.dev>
References: <583013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583013/commits/08cafb7a96f6e1f68bb753f2e9844573a7d91ced
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/peter-mdf/spiderpy) was
archived on 5 July 2023. The application it was made for no longer
exists.
---
 .../python-modules/spiderpy/default.nix       | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/spiderpy/default.nix

diff --git a/pkgs/development/python-modules/spiderpy/default.nix b/pkgs/development/python-modules/spiderpy/default.nix
deleted file mode 100644
index d62ea82b6759..000000000000
--- a/pkgs/development/python-modules/spiderpy/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "spiderpy";
-  version = "1.7.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "peternijssen";
-    repo = "spiderpy";
-    rev = version;
-    hash = "sha256-Yujy8HSMbK2DQ/913r2c74hKPYDfcHFKq04ysqxG+go=";
-  };
-
-  nativeBuildInputs = [ poetry-core ];
-
-  propagatedBuildInputs = [ requests ];
-
-  # tests don't mock remote resources
-  doCheck = false;
-
-  pythonImportsCheck = [ "spiderpy.spiderapi" ];
-
-  meta = {
-    description = "Unofficial Python wrapper for the Spider API";
-    homepage = "https://www.github.com/peternijssen/spiderpy";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3755ca8bb968..66fd12423f4f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -757,6 +757,7 @@ mapAliases {
   sphinxcontrib_httpdomain = throw "'sphinxcontrib_httpdomain' has been renamed to/replaced by 'sphinxcontrib-httpdomain'"; # Converted to throw 2025-10-29
   sphinxcontrib_newsfeed = throw "'sphinxcontrib_newsfeed' has been renamed to/replaced by 'sphinxcontrib-newsfeed'"; # Converted to throw 2025-10-29
   sphinxcontrib_plantuml = throw "'sphinxcontrib_plantuml' has been renamed to/replaced by 'sphinxcontrib-plantuml'"; # Converted to throw 2025-10-29
+  spiderpy = throw "'spiderpy' has been removed as it is archived upstream and Spider is no longer available."; # Added 2026-11-04
   sqlalchemy-utc = throw "'sqlalchemy-utc' has been removed as it was unmaintained upstream"; # Added 2026-03-19
   sqlalchemy-views = throw "'sqlalchemy-views' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-09
   sqlalchemy_1_3 = throw "'sqlalchemy_1_3' has been removed because it was actually version 1.4.54"; # added 2026-07-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6e00394aa18..5d7dd61ff271 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19957,8 +19957,6 @@ self: super: with self; {
 
   sphinxfeed-lsaffre = callPackage ../development/python-modules/sphinxfeed-lsaffre { };
 
-  spiderpy = callPackage ../development/python-modules/spiderpy { };
-
   spidev = callPackage ../development/python-modules/spidev { };
 
   spinners = callPackage ../development/python-modules/spinners { };
