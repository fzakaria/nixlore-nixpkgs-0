From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] maintainers: drop melling
Date: Thu, 12 Feb 2026 08:03:18 +0000
Message-ID: <489709.patch.4d4fd28c3247@nixpkgs.nixlore.dev>
In-Reply-To: <489709@nixpkgs.nixlore.dev>
References: <489709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489709/commits/4d4fd28c324760f911756fa7fe2e0fd842394b81
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c6e9691a71f92243e515d9b494d3967fdaa8e62)
---
 maintainers/maintainer-list.nix                             | 6 ------
 nixos/modules/programs/xastir.nix                           | 2 --
 nixos/modules/services/web-apps/cloudlog.nix                | 2 --
 nixos/tests/cloudlog.nix                                    | 3 ---
 pkgs/applications/radio/js8call/default.nix                 | 1 -
 pkgs/applications/radio/wsjtx/default.nix                   | 1 -
 pkgs/by-name/cl/cloudlog/package.nix                        | 5 +----
 pkgs/by-name/gr/gridtracker/package.nix                     | 1 -
 pkgs/by-name/gr/grig/package.nix                            | 1 -
 pkgs/by-name/xs/xsane/package.nix                           | 1 -
 pkgs/development/python-modules/clldutils/default.nix       | 1 -
 pkgs/development/python-modules/dvc-azure/default.nix       | 1 -
 pkgs/development/python-modules/dvc-gs/default.nix          | 1 -
 pkgs/development/python-modules/dvc-s3/default.nix          | 1 -
 pkgs/development/python-modules/dvc-ssh/default.nix         | 1 -
 .../python-modules/dvc-studio-client/default.nix            | 1 -
 pkgs/development/python-modules/glean-sdk/default.nix       | 1 -
 .../python-modules/iterative-telemetry/default.nix          | 1 -
 .../development/python-modules/mwparserfromhell/default.nix | 1 -
 pkgs/development/python-modules/pathy/default.nix           | 1 -
 pkgs/development/python-modules/spacy/legacy.nix            | 1 -
 pkgs/development/python-modules/sshfs/default.nix           | 1 -
 22 files changed, 1 insertion(+), 34 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e84b0efccec0..a0eeaa57df67 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16864,12 +16864,6 @@
     githubId = 6412377;
     name = "Samuel Ruprecht";
   };
-  melling = {
-    email = "mattmelling@fastmail.com";
-    github = "mattmelling";
-    githubId = 1215331;
-    name = "Matt Melling";
-  };
   melon = {
     email = "melontime05@gmail.com";
     github = "BlaiZephyr";
diff --git a/nixos/modules/programs/xastir.nix b/nixos/modules/programs/xastir.nix
index 9f6b68b33f99..81634d94dfc7 100644
--- a/nixos/modules/programs/xastir.nix
+++ b/nixos/modules/programs/xastir.nix
@@ -9,8 +9,6 @@ let
   cfg = config.programs.xastir;
 in
 {
-  meta.maintainers = with lib.maintainers; [ melling ];
-
   options.programs.xastir = {
     enable = lib.mkEnableOption "Xastir Graphical APRS client";
   };
diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
index bec59aa779e1..627c89b36768 100644
--- a/nixos/modules/services/web-apps/cloudlog.nix
+++ b/nixos/modules/services/web-apps/cloudlog.nix
@@ -518,6 +518,4 @@ in
       group = config.services.nginx.group;
     };
   };
-
-  meta.maintainers = with maintainers; [ melling ];
 }
diff --git a/nixos/tests/cloudlog.nix b/nixos/tests/cloudlog.nix
index 94be4d241f1b..a86e78289877 100644
--- a/nixos/tests/cloudlog.nix
+++ b/nixos/tests/cloudlog.nix
@@ -1,9 +1,6 @@
 { pkgs, ... }:
 {
   name = "cloudlog";
-  meta = {
-    maintainers = with pkgs.lib.maintainers; [ melling ];
-  };
   nodes = {
     machine = {
       services.mysql.package = pkgs.mariadb;
diff --git a/pkgs/applications/radio/js8call/default.nix b/pkgs/applications/radio/js8call/default.nix
index 4054474be47a..028ab8f245b1 100644
--- a/pkgs/applications/radio/js8call/default.nix
+++ b/pkgs/applications/radio/js8call/default.nix
@@ -57,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      melling
       sarcasticadmin
     ];
   };
diff --git a/pkgs/applications/radio/wsjtx/default.nix b/pkgs/applications/radio/wsjtx/default.nix
index 6c9c42d91954..a42513cbf613 100644
--- a/pkgs/applications/radio/wsjtx/default.nix
+++ b/pkgs/applications/radio/wsjtx/default.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       lasandell
       numinit
-      melling
     ];
   };
 }
diff --git a/pkgs/by-name/cl/cloudlog/package.nix b/pkgs/by-name/cl/cloudlog/package.nix
index 9c82b212717d..9f4881f9bfff 100644
--- a/pkgs/by-name/cl/cloudlog/package.nix
+++ b/pkgs/by-name/cl/cloudlog/package.nix
@@ -40,9 +40,6 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.mit;
     homepage = "https://www.magicbug.co.uk/cloudlog";
     platforms = php.meta.platforms;
-    maintainers = with lib.maintainers; [
-      melling
-      haennetz
-    ];
+    maintainers = with lib.maintainers; [ haennetz ];
   };
 }
diff --git a/pkgs/by-name/gr/gridtracker/package.nix b/pkgs/by-name/gr/gridtracker/package.nix
index bff758f929ba..236b08be4224 100644
--- a/pkgs/by-name/gr/gridtracker/package.nix
+++ b/pkgs/by-name/gr/gridtracker/package.nix
@@ -49,6 +49,5 @@ stdenv.mkDerivation rec {
     homepage = "https://gridtracker.org";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/by-name/gr/grig/package.nix b/pkgs/by-name/gr/grig/package.nix
index 3b9c9ce9b563..0dbb126f4e3e 100644
--- a/pkgs/by-name/gr/grig/package.nix
+++ b/pkgs/by-name/gr/grig/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      melling
       mafo
     ];
   };
diff --git a/pkgs/by-name/xs/xsane/package.nix b/pkgs/by-name/xs/xsane/package.nix
index b9e839b8d9c3..574504608a66 100644
--- a/pkgs/by-name/xs/xsane/package.nix
+++ b/pkgs/by-name/xs/xsane/package.nix
@@ -134,6 +134,5 @@ stdenv.mkDerivation rec {
     mainProgram = "xsane";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/clldutils/default.nix b/pkgs/development/python-modules/clldutils/default.nix
index 93e318059b08..0004a7baa5fa 100644
--- a/pkgs/development/python-modules/clldutils/default.nix
+++ b/pkgs/development/python-modules/clldutils/default.nix
@@ -60,6 +60,5 @@ buildPythonPackage rec {
     description = "Utilities for clld apps without the overhead of requiring pyramid, rdflib et al";
     homepage = "https://github.com/clld/clldutils";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/dvc-azure/default.nix b/pkgs/development/python-modules/dvc-azure/default.nix
index ffe77a5ada51..3c399770fae0 100644
--- a/pkgs/development/python-modules/dvc-azure/default.nix
+++ b/pkgs/development/python-modules/dvc-azure/default.nix
@@ -46,6 +46,5 @@ buildPythonPackage rec {
     homepage = "https://pypi.org/project/dvc-azure/${version}";
     changelog = "https://github.com/iterative/dvc-azure/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/dvc-gs/default.nix b/pkgs/development/python-modules/dvc-gs/default.nix
index 099c5512d3e7..ce9895395f80 100644
--- a/pkgs/development/python-modules/dvc-gs/default.nix
+++ b/pkgs/development/python-modules/dvc-gs/default.nix
@@ -41,6 +41,5 @@ buildPythonPackage rec {
     homepage = "https://pypi.org/project/dvc-gs/version";
     changelog = "https://github.com/iterative/dvc-gs/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/dvc-s3/default.nix b/pkgs/development/python-modules/dvc-s3/default.nix
index 8399dcb13a4c..8bc579742710 100644
--- a/pkgs/development/python-modules/dvc-s3/default.nix
+++ b/pkgs/development/python-modules/dvc-s3/default.nix
@@ -53,6 +53,5 @@ buildPythonPackage rec {
     homepage = "https://pypi.org/project/dvc-s3/${version}";
     changelog = "https://github.com/iterative/dvc-s3/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/dvc-ssh/default.nix b/pkgs/development/python-modules/dvc-ssh/default.nix
index 50110175619a..74978bdf91b7 100644
--- a/pkgs/development/python-modules/dvc-ssh/default.nix
+++ b/pkgs/development/python-modules/dvc-ssh/default.nix
@@ -57,6 +57,5 @@ buildPythonPackage rec {
     homepage = "https://pypi.org/project/dvc-ssh/${version}";
     changelog = "https://github.com/iterative/dvc-ssh/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/dvc-studio-client/default.nix b/pkgs/development/python-modules/dvc-studio-client/default.nix
index 3c14570a0cc0..c321a8a34856 100644
--- a/pkgs/development/python-modules/dvc-studio-client/default.nix
+++ b/pkgs/development/python-modules/dvc-studio-client/default.nix
@@ -43,6 +43,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/iterative/dvc-studio-client";
     changelog = "https://github.com/iterative/dvc-studio-client/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/glean-sdk/default.nix b/pkgs/development/python-modules/glean-sdk/default.nix
index 1ef0ab2a8064..69d8006deb40 100644
--- a/pkgs/development/python-modules/glean-sdk/default.nix
+++ b/pkgs/development/python-modules/glean-sdk/default.nix
@@ -61,6 +61,5 @@ buildPythonPackage rec {
     description = "Telemetry client libraries and are a part of the Glean project";
     homepage = "https://mozilla.github.io/glean/book/index.html";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/iterative-telemetry/default.nix b/pkgs/development/python-modules/iterative-telemetry/default.nix
index e89ea2ce0c7e..824c69880c3f 100644
--- a/pkgs/development/python-modules/iterative-telemetry/default.nix
+++ b/pkgs/development/python-modules/iterative-telemetry/default.nix
@@ -47,6 +47,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/iterative/iterative-telemetry";
     changelog = "https://github.com/iterative/iterative-telemetry/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/mwparserfromhell/default.nix b/pkgs/development/python-modules/mwparserfromhell/default.nix
index ef697ca333e2..eb7b05c0a5fc 100644
--- a/pkgs/development/python-modules/mwparserfromhell/default.nix
+++ b/pkgs/development/python-modules/mwparserfromhell/default.nix
@@ -32,6 +32,5 @@ buildPythonPackage rec {
     homepage = "https://mwparserfromhell.readthedocs.io/";
     changelog = "https://github.com/earwig/mwparserfromhell/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/pathy/default.nix b/pkgs/development/python-modules/pathy/default.nix
index a5ca1473d8f0..b0679b468d79 100644
--- a/pkgs/development/python-modules/pathy/default.nix
+++ b/pkgs/development/python-modules/pathy/default.nix
@@ -55,6 +55,5 @@ buildPythonPackage rec {
     mainProgram = "pathy";
     homepage = "https://github.com/justindujardin/pathy";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/spacy/legacy.nix b/pkgs/development/python-modules/spacy/legacy.nix
index c4ffb7c89956..d496dccbd523 100644
--- a/pkgs/development/python-modules/spacy/legacy.nix
+++ b/pkgs/development/python-modules/spacy/legacy.nix
@@ -24,6 +24,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/explosion/spacy-legacy";
     changelog = "https://github.com/explosion/spacy-legacy/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
index 1e89d88034d7..1900952f613d 100644
--- a/pkgs/development/python-modules/sshfs/default.nix
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -70,6 +70,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/fsspec/sshfs/";
     changelog = "https://github.com/fsspec/sshfs/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ melling ];
   };
 }
