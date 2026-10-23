From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opensearch: fix JNA temporary directory
Date: Fri, 23 Oct 2026 10:17:14 +0000
Message-ID: <577747.patch.00ed1d3ef8e2@nixpkgs.nixlore.dev>
In-Reply-To: <577747@nixpkgs.nixlore.dev>
References: <577747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577747/commits/00ed1d3ef8e2c4fc74405b027090207f0927099f
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JNA 5.16 prefers a cache directory below user.home on Linux. With
DynamicUser, this can put its native library on a noexec state mount.
OpenSearch still serves HTTP when JNA fails, but cannot install its
own system call filter.

Set jna.tmpdir to /tmp and enable PrivateTmp for custom users as well.
Keep extraJavaOptions after the module option so users can override it.
Check OpenSearch's successful filter installation in both NixOS tests.

Assisted-by: Codex (gpt-6.1-sol)
---
 nixos/modules/services/search/opensearch.nix |  4 +++-
 nixos/tests/opensearch.nix                   | 10 +++++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
index a620c38a8660..978652f37d28 100644
--- a/nixos/modules/services/search/opensearch.nix
+++ b/nixos/modules/services/search/opensearch.nix
@@ -179,7 +179,8 @@ in
       inherit (cfg) restartIfChanged;
       environment = {
         OPENSEARCH_HOME = cfg.dataDir;
-        OPENSEARCH_JAVA_OPTS = toString cfg.extraJavaOptions;
+        # JNA needs executable temporary files; the state directory can be mounted noexec.
+        OPENSEARCH_JAVA_OPTS = toString ([ "-Djna.tmpdir=/tmp" ] ++ cfg.extraJavaOptions);
         OPENSEARCH_PATH_CONF = configDir;
       };
       serviceConfig = {
@@ -263,6 +264,7 @@ in
         Restart = "always";
         TimeoutStartSec = "infinity";
         DynamicUser = usingDefaultUserAndGroup && usingDefaultDataDir;
+        PrivateTmp = true;
       }
       // (lib.optionalAttrs usingDefaultDataDir {
         StateDirectory = "opensearch";
diff --git a/nixos/tests/opensearch.nix b/nixos/tests/opensearch.nix
index 6e081ee37aa4..4da354381112 100644
--- a/nixos/tests/opensearch.nix
+++ b/nixos/tests/opensearch.nix
@@ -10,7 +10,10 @@ let
         nodes.machine = lib.mkMerge [
           {
             virtualisation.memorySize = 2048;
-            services.opensearch.enable = true;
+            services.opensearch = {
+              enable = true;
+              settings."logger.org.opensearch.bootstrap.SystemCallFilter" = "DEBUG";
+            };
           }
           extraSettings
         ];
@@ -23,6 +26,11 @@ let
           machine.succeed(
               "curl --fail localhost:9200"
           )
+          # OpenSearch can serve HTTP even when JNA fails to load.
+          machine.succeed(
+              "journalctl -b -u opensearch.service --no-pager "
+              "| grep -F 'Linux seccomp filter installation successful'"
+          )
         '';
       }
     );
