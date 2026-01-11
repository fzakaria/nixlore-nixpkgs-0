From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gandi-cli: remove
Date: Sun, 11 Jan 2026 18:34:20 +0000
Message-ID: <479110.patch.b7d2d451c9ae@nixpkgs.nixlore.dev>
In-Reply-To: <479110@nixpkgs.nixlore.dev>
References: <479110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479110/commits/b7d2d451c9aed7ff86614822e5c899a6d914c9e8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Upstream has been unmaintained since 08/2021
* The package no longer builds successfully
* There is no maintainer for this package in nixpkgs
---
 pkgs/tools/networking/gandi-cli/default.nix | 41 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/tools/networking/gandi-cli/default.nix

diff --git a/pkgs/tools/networking/gandi-cli/default.nix b/pkgs/tools/networking/gandi-cli/default.nix
deleted file mode 100644
index a75381c1fb9f..000000000000
--- a/pkgs/tools/networking/gandi-cli/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  click,
-  fetchFromGitHub,
-  ipy,
-  pyyaml,
-  requests,
-}:
-
-buildPythonApplication rec {
-  pname = "gandi-cli";
-  version = "1.6";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "Gandi";
-    repo = "gandi.cli";
-    rev = version;
-    sha256 = "sha256-KLeEbbzgqpmBjeTc5RYsFScym8xtMqVjU+H0lyDM0+o=";
-  };
-
-  propagatedBuildInputs = [
-    click
-    ipy
-    pyyaml
-    requests
-  ];
-
-  # Tests try to contact the actual remote API
-  doCheck = false;
-  pythonImportsCheck = [ "gandi" ];
-
-  meta = {
-    description = "Command-line interface to the public Gandi.net API";
-    mainProgram = "gandi";
-    homepage = "https://cli.gandi.net/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 859341ffcb82..c9074c59caf8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -651,6 +651,7 @@ mapAliases {
   fx_cast_bridge = throw "'fx_cast_bridge' has been renamed to/replaced by 'fx-cast-bridge'"; # Converted to throw 2025-10-27
   g4music = throw "'g4music' has been renamed to/replaced by 'gapless'"; # Converted to throw 2025-10-27
   gamecube-tools = throw "gamecube-tools was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
+  gandi-cli = throw "'gandi-cli' has been removed as it is unmaintained upstream"; # Added 2026-01-11
   garage_0_8 = throw "'garage_0_8' has been removed as it is unmaintained upstream"; # Added 2025-06-23
   garage_0_8_7 = throw "'garage_0_8_7' has been removed as it is unmaintained upstream"; # Added 2025-06-23
   garage_0_9 = throw "'garage_0_9' has been removed as it is unmaintained upstream"; # Added 2025-09-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d34adeb5e130..f94bfe8a0a49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2584,8 +2584,6 @@ with pkgs;
 
   uniscribe = callPackage ../tools/text/uniscribe { };
 
-  gandi-cli = python3Packages.callPackage ../tools/networking/gandi-cli { };
-
   inherit (callPackages ../tools/filesystems/garage { })
     garage
     garage_1
