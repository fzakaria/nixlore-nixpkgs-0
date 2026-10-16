From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: validate `extraApps` nextcloud version support
Date: Fri, 16 Oct 2026 18:58:21 +0000
Message-ID: <574937.patch.2989ffca7a69@nixpkgs.nixlore.dev>
In-Reply-To: <574937@nixpkgs.nixlore.dev>
References: <574937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574937/commits/2989ffca7a6900c49c1f2c55c90b73aa5b08812e
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fail at build time when a declared app from outside of nixpkgs
doesn't actually support the targeted version of nextcloud
(rather than at install/run time).
---
 nixos/modules/services/web-apps/nextcloud.nix | 76 ++++++++++++++++++-
 1 file changed, 73 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 4d37641eccbe..81c1b3e7e132 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -35,9 +35,70 @@ let
     # apps installed via cfg.extraApps
     nix-apps = {
       enabled = cfg.extraApps != { };
-      linkTarget = pkgs.linkFarm "nix-apps" (
-        lib.mapAttrsToList (name: path: { inherit name path; }) cfg.extraApps
-      );
+      linkTarget =
+        let
+          appCheckScript =
+            pkgs.writers.writePython3 "nextcloud-app-check.py"
+              {
+                libraries = [ pkgs.python3Packages.packaging ];
+              }
+              ''
+                import sys
+                from packaging import version
+                import xml.etree.ElementTree as ET
+
+                name = sys.argv[1]
+                nextcloud_version = version.parse(sys.argv[2])
+                path = sys.argv[3]
+
+                info = ET.parse(f"{path}/appinfo/info.xml").getroot()
+                nextcloud_dep = info.find('./dependencies/nextcloud')
+
+
+                def truncate(v, n):
+                    return version.Version.from_parts(release=v.release[:n])
+
+
+                min = nextcloud_dep.get('min-version')
+                if min:
+                    min_v = version.parse(min)
+                    if truncate(nextcloud_version, len(min_v.release)) < min_v:
+                        print(f"""
+                            Nextcloud app '{name}' declared minimum nextcloud
+                            version {min}, but we are on {nextcloud_version}.
+                            You can disable this check with
+                            `services.nextcloud.extraAppsCheckVersionRanges`
+                        """)
+                        exit(1)
+
+                max = nextcloud_dep.get('max-version')
+                if max:
+                    max_v = version.parse(max)
+                    if truncate(nextcloud_version, len(max_v.release)) > max_v:
+                        print(f"""
+                            Nextcloud app '{name}' declared maximum nextcloud
+                            version {max}, but we are on {nextcloud_version}.
+                            You can disable this check with
+                            `services.nextcloud.extraAppsCheckVersionRanges`
+                        """)
+                        exit(1)
+              '';
+          checkApp =
+            name: path:
+            if !cfg.extraAppsCheckVersionRanges then
+              path
+            else
+              pkgs.runCommand "nextcloud_${name}-checked" { } ''
+                ${appCheckScript} "${name}" "${cfg.package.version}" "${path}"
+                ln -s "${path}" $out
+              '';
+        in
+        pkgs.linkFarm "nix-apps" (
+          lib.mapAttrsToList (name: path: {
+            inherit name;
+            path = checkApp name path;
+          }) cfg.extraApps
+        );
       writable = false;
     };
     # apps installed via the app store.
@@ -412,6 +473,15 @@ in
         }
       '';
     };
+    extraAppsCheckVersionRanges = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Check the Nextcloud version falls within the
+        declared minimum and maximum nextcloud versions
+        of the configured extraApps.
+      '';
+    };
     extraApps = lib.mkOption {
       type = lib.types.attrsOf lib.types.package;
       default = { };
