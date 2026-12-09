From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Reapply "python3Packages.systemd-python: switch to systemdLibs"
Date: Wed, 09 Dec 2026 13:07:24 +0000
Message-ID: <599822.patch.ba3c723f1b1c@nixpkgs.nixlore.dev>
In-Reply-To: <599822@nixpkgs.nixlore.dev>
References: <599822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599822/commits/ba3c723f1b1c19e6feffe164f7a7023682d0ab31
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7a33dd082ee412cf55d1a3bf80e75d088447258a.

Fine now that https://github.com/NixOS/nixpkgs/pull/571072 landed.
---
 pkgs/development/python-modules/systemd-python/default.nix | 6 ++----
 pkgs/top-level/python-packages.nix                         | 4 +---
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/systemd-python/default.nix b/pkgs/development/python-modules/systemd-python/default.nix
index 932b2b512f8a..157b4682cbda 100644
--- a/pkgs/development/python-modules/systemd-python/default.nix
+++ b/pkgs/development/python-modules/systemd-python/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   libredirect,
-  systemd,
+  systemdLibs,
   pkg-config,
   pytest,
   python,
@@ -26,9 +26,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  # Not systemdLibs: journal reading silently returns no entries against it
-  # (see https://github.com/NixOS/nixpkgs/issues/546650).
-  buildInputs = [ systemd ];
+  buildInputs = [ systemdLibs ];
 
   nativeCheckInputs = [
     libredirect.hook
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c759c0f95b1..4ba86a3d832e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20803,9 +20803,7 @@ self: super: with self; {
 
   systembridgeconnector = callPackage ../development/python-modules/systembridgeconnector { };
 
-  systemd-python = callPackage ../development/python-modules/systemd-python {
-    inherit (pkgs) systemd;
-  };
+  systemd-python = callPackage ../development/python-modules/systemd-python { };
 
   systemdunitparser = callPackage ../development/python-modules/systemdunitparser { };
 
