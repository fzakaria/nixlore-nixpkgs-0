From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/rancher: enable SSH backdoor in interactive tests
Date: Wed, 12 Aug 2026 19:17:23 +0000
Message-ID: <552022.patch.afd1217ad16c@nixpkgs.nixlore.dev>
In-Reply-To: <552022@nixpkgs.nixlore.dev>
References: <552022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552022/commits/afd1217ad16ce878d63a753aa981b71ea2b8b15b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 693d541dd66449bb863ec036961d7442c9ff7555)
---
 nixos/tests/rancher/auto-deploy.nix   | 1 +
 nixos/tests/rancher/configuration.nix | 2 ++
 nixos/tests/rancher/etcd.nix          | 1 +
 nixos/tests/rancher/multi-node.nix    | 1 +
 nixos/tests/rancher/single-node.nix   | 1 +
 5 files changed, 6 insertions(+)

diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
index b9c2a80cbd5a..d1bb68637190 100644
--- a/nixos/tests/rancher/auto-deploy.nix
+++ b/nixos/tests/rancher/auto-deploy.nix
@@ -104,6 +104,7 @@ let
 in
 {
   name = "${rancherPackage.name}-auto-deploy";
+  interactive.sshBackdoor.enable = true;
 
   nodes.machine =
     { pkgs, ... }:
diff --git a/nixos/tests/rancher/configuration.nix b/nixos/tests/rancher/configuration.nix
index 03f70a345d78..c5b1688a944d 100644
--- a/nixos/tests/rancher/configuration.nix
+++ b/nixos/tests/rancher/configuration.nix
@@ -21,6 +21,8 @@ let
 in
 {
   name = "${rancherPackage.name}-configuration";
+  interactive.sshBackdoor.enable = true;
+
   nodes.machine =
     { ... }:
     {
diff --git a/nixos/tests/rancher/etcd.nix b/nixos/tests/rancher/etcd.nix
index d3db6530e0fb..01558bf43b1a 100644
--- a/nixos/tests/rancher/etcd.nix
+++ b/nixos/tests/rancher/etcd.nix
@@ -13,6 +13,7 @@
 
 {
   name = "${rancherPackage.name}-etcd";
+  interactive.sshBackdoor.enable = true;
 
   nodes = {
 
diff --git a/nixos/tests/rancher/multi-node.nix b/nixos/tests/rancher/multi-node.nix
index 6e5584f0cd7a..35f977e19a22 100644
--- a/nixos/tests/rancher/multi-node.nix
+++ b/nixos/tests/rancher/multi-node.nix
@@ -68,6 +68,7 @@ let
 in
 {
   name = "${rancherPackage.name}-multi-node";
+  interactive.sshBackdoor.enable = true;
 
   nodes = {
     server =
diff --git a/nixos/tests/rancher/single-node.nix b/nixos/tests/rancher/single-node.nix
index 44009a9b0276..ec8d27bfc4c7 100644
--- a/nixos/tests/rancher/single-node.nix
+++ b/nixos/tests/rancher/single-node.nix
@@ -45,6 +45,7 @@ let
 in
 {
   name = "${rancherPackage.name}-single-node";
+  interactive.sshBackdoor.enable = true;
 
   nodes.machine =
     { config, pkgs, ... }:
