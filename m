From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/routinator: Use /var/cache instead of /var/lib by default
Date: Sat, 25 Jul 2026 12:21:56 +0000
Message-ID: <545587.patch.e43b642febb6@nixpkgs.nixlore.dev>
In-Reply-To: <545587@nixpkgs.nixlore.dev>
References: <545587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545587/commits/e43b642febb68cc5303492e1670ba05b38c15bc9
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit modifies the default of where to store the RPKI data from the
state directory to the cache directory.

The change is opinionated, although discussed upstream with positive
feedback so far, see: NLnetLabs/routinator#1107

I am happy to delay this PR until upstream was resolved, but I am also
happy in merging it already, as /var/cache seems to be the better location
for this data in my opinion, as it can always be recreated by fetching the
respective data sources again.  Besides, many backup systems are designed to
exclude /var/cache by default and these validation files are files one really
does not want to backup due to their large quantity.
---
 nixos/modules/services/networking/routinator.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
index 22b3c4aafd86..56ac1e140340 100644
--- a/nixos/modules/services/networking/routinator.nix
+++ b/nixos/modules/services/networking/routinator.nix
@@ -15,6 +15,7 @@ let
     mkPackageOption
     mkOption
     types
+    versionAtLeast
     ;
   inherit (utils) escapeSystemdExecArgs;
   cfg = config.services.routinator;
@@ -53,7 +54,17 @@ in
             description = ''
               The path where the collected RPKI data is stored.
             '';
-            default = "/var/lib/routinator/rpki-cache";
+            default =
+              if versionAtLeast config.system.stateVersion "26.11" then
+                "/var/cache/routinator/rpki-cache"
+              else
+                "/var/lib/routinator/rpki-cache";
+            defaultText = ''
+              if versionAtLeast config.system.stateVersion "26.11" then
+                "/var/cache/routinator/rpki-cache"
+              else
+                "/var/lib/routinator/rpki-cache";
+            '';
           };
           log-level = mkOption {
             type = types.nullOr (
@@ -180,7 +191,8 @@ in
         ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
-        StateDirectory = "routinator";
+        CacheDirectory = mkIf (versionAtLeast config.system.stateVersion "26.11") "routinator";
+        StateDirectory = mkIf (!(versionAtLeast config.system.stateVersion "26.11")) "routinator";
         SystemCallArchitectures = "native";
         SystemCallErrorNumber = "EPERM";
         SystemCallFilter = "@system-service";
