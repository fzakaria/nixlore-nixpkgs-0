From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] av-98: drop
Date: Fri, 03 Oct 2025 12:54:04 +0000
Message-ID: <448228.patch.0feef16e61f7@nixpkgs.nixlore.dev>
In-Reply-To: <448228@nixpkgs.nixlore.dev>
References: <448228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448228/commits/0feef16e61f7182f639e219e3ac1703ca0cd6e82
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on a package that has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 .../networking/browsers/av-98/default.nix     | 34 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/av-98/default.nix

diff --git a/pkgs/applications/networking/browsers/av-98/default.nix b/pkgs/applications/networking/browsers/av-98/default.nix
deleted file mode 100644
index a4fe248efef3..000000000000
--- a/pkgs/applications/networking/browsers/av-98/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchgit,
-}:
-python3Packages.buildPythonApplication {
-  pname = "av-98";
-  version = "1.0.2dev";
-  format = "setuptools";
-
-  src = fetchgit {
-    url = "https://tildegit.org/solderpunk/AV-98.git";
-    rev = "96cf8e13fe5714c8cdc754f51eef9f0293b8ca1f";
-    sha256 = "09iskh33hl5aaif763j1fmbz7yvf0yqsxycfd41scj7vbwdsbxl0";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    ansiwrap
-    cryptography
-  ];
-
-  # No tests are available
-  doCheck = false;
-  pythonImportsCheck = [ "av98" ];
-
-  meta = with lib; {
-    homepage = "https://tildegit.org/solderpunk/AV-98";
-    description = "Experimental console client for the Gemini protocol";
-    mainProgram = "av98";
-    license = licenses.bsd2;
-
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1ad33906f1d2..321654ff5e10 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -489,6 +489,7 @@ mapAliases {
   aumix = throw "'aumix' has been removed due to lack of maintenance upstream. Consider using 'pamixer' for CLI or 'pavucontrol' for GUI"; # Added 2024-09-14
   authy = throw "'authy' has been removed since it reached end of life"; # Added 2024-04-19
   autoadb = throw "'autoadb' has been removed due to lack of maintenance upstream"; # Added 2025-01-25
+  av-98 = throw "'av-98' has been removed because it has been broken since at least November 2024."; # Added 2025-10-03
   avldrums-lv2 = throw "'avldrums-lv2' has been renamed to/replaced by 'x42-avldrums'"; # Converted to throw 2024-10-17
   avr-sim = throw "'avr-sim' has been removed as it was broken and unmaintained. Possible alternatives are 'simavr', SimulAVR and AVRStudio."; # Added 2025-05-31
   axmldec = throw "'axmldec' has been removed as it was broken and unmaintained for 8 years"; # Added 2025-05-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f7965364e78..a809940f7354 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10992,8 +10992,6 @@ with pkgs;
 
   audacious = audacious-bare.override { withPlugins = true; };
 
-  av-98 = callPackage ../applications/networking/browsers/av-98 { };
-
   bambootracker-qt6 = bambootracker.override { withQt6 = true; };
 
   ausweisapp = qt6Packages.callPackage ../applications/misc/ausweisapp { };
