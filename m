From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixosTests.syncthing*: remove pkgs arguments
Date: Tue, 29 Sep 2026 12:45:09 +0000
Message-ID: <568245.patch.db9f4db6f49f@nixpkgs.nixlore.dev>
In-Reply-To: <568245@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245/commits/db9f4db6f49fb073648996ed4e06074bf477ac47
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace `pkgs.lib` with `lib` where necessary, and remove the
now-unneeded `pkgs` arguments to the NixOS Syncthing test files.  No
functional impact, this is simply minor housekeeping.
---
 nixos/tests/syncthing/defaults.nix     | 4 ++--
 nixos/tests/syncthing/folders.nix      | 2 +-
 nixos/tests/syncthing/init.nix         | 4 ++--
 nixos/tests/syncthing/main.nix         | 4 ++--
 nixos/tests/syncthing/many-devices.nix | 2 +-
 nixos/tests/syncthing/no-settings.nix  | 4 ++--
 nixos/tests/syncthing/relay.nix        | 2 +-
 7 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/syncthing/defaults.nix b/nixos/tests/syncthing/defaults.nix
index 4e214651fbc6..d592be270103 100644
--- a/nixos/tests/syncthing/defaults.nix
+++ b/nixos/tests/syncthing/defaults.nix
@@ -1,10 +1,10 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 let
   expectedPath = "/tmp/syncthing-default";
 in
 {
   name = "syncthing-defaults";
-  meta.maintainers = with pkgs.lib.maintainers; [ seudonym ];
+  meta.maintainers = with lib.maintainers; [ seudonym ];
 
   containers.machine =
     { pkgs, ... }:
diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
index dd802ccde283..9126471d05b8 100644
--- a/nixos/tests/syncthing/folders.nix
+++ b/nixos/tests/syncthing/folders.nix
@@ -154,7 +154,7 @@ let
 in
 {
   name = "syncthing-folders";
-  meta.maintainers = with pkgs.lib.maintainers; [ zarelit ];
+  meta.maintainers = with lib.maintainers; [ zarelit ];
 
   # Run from the root of the nixpkgs repository with
   #
diff --git a/nixos/tests/syncthing/init.nix b/nixos/tests/syncthing/init.nix
index a8707cf547c9..31dd176f2563 100644
--- a/nixos/tests/syncthing/init.nix
+++ b/nixos/tests/syncthing/init.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 let
 
   testId = "7CFNTQM-IMTJBHJ-3UWRDIU-ZGQJFR6-VCXZ3NB-XUH3KZO-N52ITXR-LAIYUAU";
@@ -6,7 +6,7 @@ let
 in
 {
   name = "syncthing-init";
-  meta.maintainers = with pkgs.lib.maintainers; [ lassulus ];
+  meta.maintainers = with lib.maintainers; [ lassulus ];
 
   containers.machine = {
     services.syncthing = {
diff --git a/nixos/tests/syncthing/main.nix b/nixos/tests/syncthing/main.nix
index 06ee1a13c796..1ec8e931f848 100644
--- a/nixos/tests/syncthing/main.nix
+++ b/nixos/tests/syncthing/main.nix
@@ -1,7 +1,7 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 {
   name = "syncthing";
-  meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
+  meta.maintainers = with lib.maintainers; [ chkno ];
 
   containers = rec {
     a = { pkgs, ... }: {
diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index 7bfdce8aae4c..925333bf4e71 100644
--- a/nixos/tests/syncthing/many-devices.nix
+++ b/nixos/tests/syncthing/many-devices.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 
 # This nixosTest is supposed to check the following:
 #
diff --git a/nixos/tests/syncthing/no-settings.nix b/nixos/tests/syncthing/no-settings.nix
index 2797e104ef6a..9e5618952b76 100644
--- a/nixos/tests/syncthing/no-settings.nix
+++ b/nixos/tests/syncthing/no-settings.nix
@@ -1,7 +1,7 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 {
   name = "syncthing-no-settings";
-  meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
+  meta.maintainers = with lib.maintainers; [ chkno ];
 
   containers = {
     a = {
diff --git a/nixos/tests/syncthing/relay.nix b/nixos/tests/syncthing/relay.nix
index 50179937c48e..d5408b7154a7 100644
--- a/nixos/tests/syncthing/relay.nix
+++ b/nixos/tests/syncthing/relay.nix
@@ -1,4 +1,4 @@
-{ lib, pkgs, ... }:
+{ lib, ... }:
 {
   name = "syncthing-relay";
   meta.maintainers = [ ];
