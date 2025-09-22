From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.jenkins: fix running on darwin hosts
Date: Mon, 22 Sep 2025 17:02:08 +0000
Message-ID: <445282.patch.444d9c47028b@nixpkgs.nixlore.dev>
In-Reply-To: <445282@nixpkgs.nixlore.dev>
References: <445282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445282/commits/444d9c47028b98f2b89b6ff997f02ce43b9fa518
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/jenkins.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/jenkins.nix b/nixos/tests/jenkins.nix
index dcfd5a03bab6..e54ef84d127d 100644
--- a/nixos/tests/jenkins.nix
+++ b/nixos/tests/jenkins.nix
@@ -4,10 +4,10 @@
 #   3. jenkins service not started on slave node
 #   4. declarative jobs can be added and removed
 
-{ pkgs, ... }:
+{ config, lib, ... }:
 {
   name = "jenkins";
-  meta = with pkgs.lib.maintainers; {
+  meta = with lib.maintainers; {
     maintainers = [
       bjornfor
     ];
@@ -60,7 +60,7 @@
         };
 
         specialisation.noJenkinsJobs.configuration = {
-          services.jenkins.jobBuilder.nixJobs = pkgs.lib.mkForce [ ];
+          services.jenkins.jobBuilder.nixJobs = lib.mkForce [ ];
         };
 
         # should have no effect
@@ -89,6 +89,7 @@
   testScript =
     { nodes, ... }:
     let
+      pkgs = config.node.pkgs;
       configWithoutJobs = "${nodes.master.system.build.toplevel}/specialisation/noJenkinsJobs";
       jenkinsPort = nodes.master.services.jenkins.port;
       jenkinsUrl = "http://localhost:${toString jenkinsPort}";
