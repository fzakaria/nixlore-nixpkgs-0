From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.systemd-python: switch to systemdLibs"
Date: Wed, 29 Jul 2026 05:56:13 +0000
Message-ID: <546971.patch.7a33dd082ee4@nixpkgs.nixlore.dev>
In-Reply-To: <546971@nixpkgs.nixlore.dev>
References: <546971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546971/commits/7a33dd082ee412cf55d1a3bf80e75d088447258a
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5f6876faa1b340550c753e750e7ef03b3cee4996.
---
 pkgs/development/python-modules/systemd-python/default.nix | 6 ++++--
 pkgs/top-level/python-packages.nix                         | 4 +++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/systemd-python/default.nix b/pkgs/development/python-modules/systemd-python/default.nix
index 157b4682cbda..932b2b512f8a 100644
--- a/pkgs/development/python-modules/systemd-python/default.nix
+++ b/pkgs/development/python-modules/systemd-python/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   libredirect,
-  systemdLibs,
+  systemd,
   pkg-config,
   pytest,
   python,
@@ -26,7 +26,9 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ systemdLibs ];
+  # Not systemdLibs: journal reading silently returns no entries against it
+  # (see https://github.com/NixOS/nixpkgs/issues/546650).
+  buildInputs = [ systemd ];
 
   nativeCheckInputs = [
     libredirect.hook
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42b200532bc1..784a614066b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19854,7 +19854,9 @@ self: super: with self; {
 
   systembridgemodels = callPackage ../development/python-modules/systembridgemodels { };
 
-  systemd-python = callPackage ../development/python-modules/systemd-python { };
+  systemd-python = callPackage ../development/python-modules/systemd-python {
+    inherit (pkgs) systemd;
+  };
 
   systemdunitparser = callPackage ../development/python-modules/systemdunitparser { };
 
