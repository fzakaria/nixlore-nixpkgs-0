From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.upass: remove
Date: Sun, 08 Nov 2026 10:40:52 +0000
Message-ID: <584896.patch.1ddf4e6264ba@nixpkgs.nixlore.dev>
In-Reply-To: <584896@nixpkgs.nixlore.dev>
References: <584896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584896/commits/1ddf4e6264ba777efe491798a4df437a3210cca2
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../python-modules/upass/default.nix          | 46 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/upass/default.nix

diff --git a/pkgs/development/python-modules/upass/default.nix b/pkgs/development/python-modules/upass/default.nix
deleted file mode 100644
index e14ac62c747f..000000000000
--- a/pkgs/development/python-modules/upass/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pyperclip,
-  urwid,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "upass";
-  version = "0.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Kwpolska";
-    repo = "upass";
-    rev = "v${version}";
-    hash = "sha256-IlNqPmDaRZ3yRV8O6YKjQkZ3fKNcFgzJHtIX0ADrOyU=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pyperclip
-    urwid
-  ];
-
-  # Project thas no tests
-  doCheck = false;
-
-  postInstall = ''
-    export HOME=$(mktemp -d);
-    mkdir $HOME/.config
-  '';
-
-  pythonImportsCheck = [ "upass" ];
-
-  meta = {
-    description = "Console UI for pass";
-    mainProgram = "upass";
-    homepage = "https://github.com/Kwpolska/upass";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 04be21c42cbb..d3d386141977 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -838,6 +838,7 @@ mapAliases {
   unifi = throw "'unifi' has been removed as upstream was archived in 2017"; # Added 2025-08-25
   unifiled = throw "'unifiled' has been removed because Home Assistant dropped the integration"; # Added 2026-06-04
   unittest-data-provider = throw "'unittest-data-provider' has been removed as it was unused, unmaintained, and upstream suggests 'pytest parameterize' instead."; # Added 2026-05-22
+  upass = throw "'upass' has been removed, as its upstream repository has been archived"; # Added 2026-11-08
   update_checker = throw "'update_checker' has been renamed to/replaced by 'update-checker'"; # Converted to throw 2025-10-29
   uranium = throw "'uranium' has been removed, as it was unmaintained in nixpkgs"; # Added 2026-05-22
   vcver = throw "vcver has been removed, since it was an unused leaf package"; # added 2025-08-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f2f454aa1514..cb6db49fd75e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22267,8 +22267,6 @@ self: super: with self; {
 
   uonet-request-signer-hebe = callPackage ../development/python-modules/uonet-request-signer-hebe { };
 
-  upass = callPackage ../development/python-modules/upass { };
-
   upb-lib = callPackage ../development/python-modules/upb-lib { };
 
   upcloud-api = callPackage ../development/python-modules/upcloud-api { };
