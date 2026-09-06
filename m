From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.twitter: drop
Date: Sun, 06 Sep 2026 06:16:17 +0000
Message-ID: <560438.patch.797d8f383dfb@nixpkgs.nixlore.dev>
In-Reply-To: <560438@nixpkgs.nixlore.dev>
References: <560438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560438/commits/797d8f383dfb5be7c02c0a428266fd0de04ca3c3
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/twitter/default.nix        | 33 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/twitter/default.nix

diff --git a/pkgs/development/python-modules/twitter/default.nix b/pkgs/development/python-modules/twitter/default.nix
deleted file mode 100644
index 8560861855dd..000000000000
--- a/pkgs/development/python-modules/twitter/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools-scm,
-  certifi,
-}:
-
-buildPythonPackage rec {
-  pname = "twitter";
-  version = "1.19.6";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-gN3WmuLuuIMT/u3uoxvxGf1ueVQe5bN6u5xD0jMZThA=";
-  };
-
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [ certifi ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "twitter" ];
-
-  meta = {
-    description = "Twitter API library";
-    homepage = "https://mike.verdone.ca/twitter/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ thoughtpolice ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 392f43f60f20..09502f39070c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -758,6 +758,7 @@ mapAliases {
   trezor_agent = throw "'trezor_agent' has been renamed to/replaced by 'trezor-agent'"; # Converted to throw 2025-10-29
   tvdb_api = throw "'tvdb_api' has been renamed to/replaced by 'tvdb-api'"; # Converted to throw 2025-10-29
   tweedledum = throw "'tweedledum' has been removed due to lack of upstream maintenance."; # Added 2025-11-22
+  twitter = throw "'twitter' has been removed because it was archived upstream"; # Added 2026-09-06
   typed-ast = throw "typed-ast was removed because it went end of life in July 2023"; # added 2025-05-24
   typedmonarchmoney = throw "'typedmonarchmoney' was removed because Home Assistant switched to 'monarchmoneycommunity'"; # added 2026-08-05
   typer-slim = warnAlias "typer-slim was an alias package of typer that only depended on it and has been removed." typer; # added 2026-02-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1af34ca48455..981e858810e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21235,8 +21235,6 @@ self: super: with self; {
 
   twitchapi = callPackage ../development/python-modules/twitchapi { };
 
-  twitter = callPackage ../development/python-modules/twitter { };
-
   twitterapi = callPackage ../development/python-modules/twitterapi { };
 
   twofish = callPackage ../development/python-modules/twofish { };
