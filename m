From: "Paul-Henri Froidmont" <git.contact-57n2p@froidmont.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/patroni: remove dead code
Date: Wed, 27 Aug 2025 22:24:39 +0000
Message-ID: <437693.patch.302721d5b2ba@nixpkgs.nixlore.dev>
In-Reply-To: <437693@nixpkgs.nixlore.dev>
References: <437693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437693/commits/302721d5b2bac3fb89a2418555b22caa2ee9641f
X-GitHub-Login: phfroidmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/patroni/default.nix | 11 -----------
 nixos/tests/patroni.nix                            |  1 -
 2 files changed, 12 deletions(-)

diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
index c304a266967a..6402cd8c8d24 100644
--- a/nixos/modules/services/cluster/patroni/default.nix
+++ b/nixos/modules/services/cluster/patroni/default.nix
@@ -117,17 +117,6 @@ in
       '';
     };
 
-    otherNodesIps = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
-      example = [
-        "192.168.1.2"
-        "192.168.1.3"
-      ];
-      description = ''
-        IP addresses of the other nodes.
-      '';
-    };
-
     restApiPort = lib.mkOption {
       type = lib.types.port;
       default = 8008;
diff --git a/nixos/tests/patroni.nix b/nixos/tests/patroni.nix
index 63f8413e41f9..112d289c75be 100644
--- a/nixos/tests/patroni.nix
+++ b/nixos/tests/patroni.nix
@@ -39,7 +39,6 @@ import ./make-test-python.nix (
           scope = "cluster1";
           name = "node${toString (index + 1)}";
           nodeIp = ip;
-          otherNodesIps = builtins.filter (h: h != ip) nodesIps;
           softwareWatchdog = true;
 
           settings = {
