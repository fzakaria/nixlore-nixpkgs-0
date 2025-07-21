From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/lib/testing: add separate configuration option for composability
Date: Mon, 21 Jul 2025 17:30:07 +0000
Message-ID: <427207.patch.4ab95e56d6e4@nixpkgs.nixlore.dev>
In-Reply-To: <427207@nixpkgs.nixlore.dev>
References: <427207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427207/commits/4ab95e56d6e4a093cfc0e5a3cf3a99a362224702
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need in NGIpkgs to access configurations.

Can be accessed by:
    nix-repl> nixosTests.<test>.config.configurations.<node>

Co-authored-by: Luj <julien@malka.sh>
Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/lib/testing/nodes.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 1f562a5f4f26..44d03c218916 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -82,6 +82,14 @@ in
 {
 
   options = {
+    configurations = mkOption {
+      # we use types.raw instead of submodules or other because
+      # we get the path back from it
+      type = types.lazyAttrsOf types.raw;
+      description = "Path to a node's test configuration";
+      default = { };
+    };
+
     sshBackdoor = {
       enable = mkOption {
         default = config.enableDebugHook;
@@ -200,6 +208,8 @@ in
       }
     ) config.nodes;
 
+    nodes = mapAttrs (_: v: { imports = [ v ]; }) config.configurations;
+
     passthru.nodes = config.nodesCompat;
 
     extraDriverArgs = mkIf config.sshBackdoor.enable [
