From: "Steven Pease" <peasteven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercurial: 6.9.4 -> 7.1.1 mercurialFull: 6.9.4 -> 7.1.1
Date: Sun, 14 Sep 2025 16:55:52 +0000
Message-ID: <442949.patch.adc1fe7b7968@nixpkgs.nixlore.dev>
In-Reply-To: <442949@nixpkgs.nixlore.dev>
References: <442949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442949/commits/adc1fe7b7968aa91a68dd7bddb1e3c5383a31439
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mercurial/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 1b2fae4ac84a..a971d02a51a7 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -31,18 +31,20 @@ let
     docutils
     python
     fb-re2
+    pip
     pygit2
     pygments
     setuptools
+    setuptools_scm
     ;
 
   self = python3Packages.buildPythonApplication rec {
     pname = "mercurial${lib.optionalString fullBuild "-full"}";
-    version = "6.9.4";
+    version = "7.1.1";
 
     src = fetchurl {
       url = "https://mercurial-scm.org/release/mercurial-${version}.tar.gz";
-      hash = "sha256-fqDoOeyDRSd90Z0HJQtEJhNNxdZoL/iAqGorCbTjjs0=";
+      hash = "sha256-R89muonBdVNvr4RMm0zZYutDKvtRbAc+UfQ2vz8LwUg=";
     };
 
     format = "other";
@@ -54,7 +56,7 @@ let
         rustPlatform.fetchCargoVendor {
           inherit src;
           name = "mercurial-${version}";
-          hash = "sha256-k/K1BupCqnlB++2T7hJxu82yID0jG8HwLNmb2eyx29o=";
+          hash = "sha256-REMgZ1TiVTDbvT8TCd4EeHfYT/xMJfC4E6weLJFT6Rw=";
           sourceRoot = "mercurial-${version}/rust";
         }
       else
@@ -70,6 +72,8 @@ let
       gettext
       installShellFiles
       setuptools
+      pip
+      setuptools_scm
     ]
     ++ lib.optionals rustSupport [
       rustPlatform.cargoSetupHook
