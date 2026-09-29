From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixosTests.syncthing*: use containers
Date: Tue, 29 Sep 2026 12:45:05 +0000
Message-ID: <568245.patch.e1c51867b439@nixpkgs.nixlore.dev>
In-Reply-To: <568245@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245/commits/e1c51867b439298bc9f3e536e6efc42df7c50101
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduce test overheads and closure sizes by running the NixOS syncthing
tests using containers where possible, rather than fully-fledged VMs.
---
 nixos/tests/syncthing/defaults.nix     | 2 +-
 nixos/tests/syncthing/folders.nix      | 2 +-
 nixos/tests/syncthing/init.nix         | 2 +-
 nixos/tests/syncthing/main.nix         | 2 +-
 nixos/tests/syncthing/many-devices.nix | 2 +-
 nixos/tests/syncthing/no-settings.nix  | 2 +-
 nixos/tests/syncthing/relay.nix        | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/syncthing/defaults.nix b/nixos/tests/syncthing/defaults.nix
index cd90d40770e5..4e214651fbc6 100644
--- a/nixos/tests/syncthing/defaults.nix
+++ b/nixos/tests/syncthing/defaults.nix
@@ -6,7 +6,7 @@ in
   name = "syncthing-defaults";
   meta.maintainers = with pkgs.lib.maintainers; [ seudonym ];
 
-  nodes.machine =
+  containers.machine =
     { pkgs, ... }:
     {
       environment.systemPackages = [
diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
index 06ee16e1c3a6..dd802ccde283 100644
--- a/nixos/tests/syncthing/folders.nix
+++ b/nixos/tests/syncthing/folders.nix
@@ -184,7 +184,7 @@ in
     '';
   };
 
-  nodes = lib.genAttrs nodeNames (n: {
+  containers = lib.genAttrs nodeNames (n: {
     imports = [
       commonNodeConfigModule
       nodeConfigModules."${n}"
diff --git a/nixos/tests/syncthing/init.nix b/nixos/tests/syncthing/init.nix
index 8424b052f6fc..a8707cf547c9 100644
--- a/nixos/tests/syncthing/init.nix
+++ b/nixos/tests/syncthing/init.nix
@@ -8,7 +8,7 @@ in
   name = "syncthing-init";
   meta.maintainers = with pkgs.lib.maintainers; [ lassulus ];
 
-  nodes.machine = {
+  containers.machine = {
     services.syncthing = {
       enable = true;
       settings.devices.testDevice = {
diff --git a/nixos/tests/syncthing/main.nix b/nixos/tests/syncthing/main.nix
index a16d77aebce4..401e92805aa9 100644
--- a/nixos/tests/syncthing/main.nix
+++ b/nixos/tests/syncthing/main.nix
@@ -3,7 +3,7 @@
   name = "syncthing";
   meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
 
-  nodes = rec {
+  containers = rec {
     a = {
       environment.systemPackages = with pkgs; [
         curl
diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index 9faaf58a090e..0825fabdc78f 100644
--- a/nixos/tests/syncthing/many-devices.nix
+++ b/nixos/tests/syncthing/many-devices.nix
@@ -178,7 +178,7 @@ in
   name = "syncthing-many-devices";
   meta.maintainers = with lib.maintainers; [ doronbehar ];
 
-  nodes.machine = {
+  containers.machine = {
     services.syncthing = {
       enable = true;
       overrideDevices = true;
diff --git a/nixos/tests/syncthing/no-settings.nix b/nixos/tests/syncthing/no-settings.nix
index c389d95ac7fa..05e287a5ac1d 100644
--- a/nixos/tests/syncthing/no-settings.nix
+++ b/nixos/tests/syncthing/no-settings.nix
@@ -3,7 +3,7 @@
   name = "syncthing-no-settings";
   meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
 
-  nodes = {
+  containers = {
     a = {
       environment.systemPackages = with pkgs; [
         curl
diff --git a/nixos/tests/syncthing/relay.nix b/nixos/tests/syncthing/relay.nix
index e43f2e58f5ef..43bf93a44743 100644
--- a/nixos/tests/syncthing/relay.nix
+++ b/nixos/tests/syncthing/relay.nix
@@ -3,7 +3,7 @@
   name = "syncthing-relay";
   meta.maintainers = [ ];
 
-  nodes.machine = {
+  containers.machine = {
     environment.systemPackages = [ pkgs.jq ];
     services.syncthing.relay = {
       enable = true;
