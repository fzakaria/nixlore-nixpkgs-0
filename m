From: "fdeitylink" <11952260+fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] discord: disable updates via mock server on darwin
Date: Thu, 05 Nov 2026 01:00:47 +0000
Message-ID: <583412.patch.81dc1852b7ef@nixpkgs.nixlore.dev>
In-Reply-To: <583412@nixpkgs.nixlore.dev>
References: <583412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583412/commits/81dc1852b7efe84a17344c5ac85cf947cd915032
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, Discord uses the new native updater, which provides no direct
way to pin a version or block updates (i.e. no
`SKIP_{HOST,MODULE}_UPDATE`) option. The native updater module's
`UpdateToLatest` command takes `skip_{host,module,all_module}_delta`
parameters, but Discord's host distro provides no way to configure
these.

Instead, on Darwin, change the update blocking script to spin up a mock
update server and set the `NEW_UPDATE_ENDPOINT` option to point to it.
The server handles a single request, returning the "latest" version
manifest which actually reflects the package's current manifest. The
server exits after servicing the request so it is not left running in
the background
---
 pkgs/by-name/di/discord/darwin.nix            |  2 +-
 .../di/discord/disable-breaking-updates.py    | 46 +++++++++++++------
 pkgs/by-name/di/discord/package.nix           | 38 +++++++++++++++
 3 files changed, 71 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/di/discord/darwin.nix b/pkgs/by-name/di/discord/darwin.nix
index c124b0630412..85ed56187e3a 100644
--- a/pkgs/by-name/di/discord/darwin.nix
+++ b/pkgs/by-name/di/discord/darwin.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     # wrap executable to $out/bin
     mkdir -p $out/bin
     makeWrapper "$out/Applications/${desktopName}.app/Contents/MacOS/${binaryName}" "$out/bin/${binaryName}" \
-      ${lib.strings.optionalString disableUpdates "--run ${lib.getExe finalAttrs.disableBreakingUpdates}"} \
+      ${lib.strings.optionalString disableUpdates "--run \"${lib.getExe finalAttrs.disableBreakingUpdates} &\""} \
       --run "${finalAttrs.stageModules} \"$out/share/${pname}/modules\" \"$out/share/${pname}/deltas.json\"" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
 
diff --git a/pkgs/by-name/di/discord/disable-breaking-updates.py b/pkgs/by-name/di/discord/disable-breaking-updates.py
index 3e306be4731a..060b2ced9d6c 100644
--- a/pkgs/by-name/di/discord/disable-breaking-updates.py
+++ b/pkgs/by-name/di/discord/disable-breaking-updates.py
@@ -16,6 +16,7 @@ import json
 import os
 import sys
 from pathlib import Path
+from http.server import HTTPServer, SimpleHTTPRequestHandler
 
 config_home = os.environ.get("DISCORD_USER_DATA_DIR")
 if config_home is None:
@@ -44,22 +45,39 @@ if os.path.exists(settings_path):
 else:
     settings = {}
 
-# The module directory is pinned in the Nix store and cannot accept updates
-required_settings = {"SKIP_HOST_UPDATE": True, "SKIP_MODULE_UPDATE": True}
+class ManifestRequestHandler(SimpleHTTPRequestHandler):
+    def __init__(self, request, client_address, server):
+        super().__init__(request, client_address, server, directory="@serveDir@")
 
-missing_settings = {
-    key: value for key, value in required_settings.items() if settings.get(key) != value
-}
+try:
+    if sys.platform == "darwin":
+        httpd = HTTPServer(('localhost', 0), ManifestRequestHandler)
+        required_settings = {"NEW_UPDATE_ENDPOINT": f"http://localhost:{httpd.server_port}"}
+    else:
+        # The module directory is pinned in the Nix store and cannot accept updates
+        required_settings = {"SKIP_HOST_UPDATE": True, "SKIP_MODULE_UPDATE": True}
 
-if missing_settings:
-    settings.update(missing_settings)
+    missing_settings = {
+        key: value for key, value in required_settings.items() if settings.get(key) != value
+    }
 
-    os.makedirs(os.path.dirname(settings_path), exist_ok=True)
+    if missing_settings:
+        settings.update(missing_settings)
 
-    with settings_path_temp.open("w", encoding="utf-8") as settings_file_temp:
-        json.dump(settings, settings_file_temp, indent=2)
+        os.makedirs(os.path.dirname(settings_path), exist_ok=True)
 
-    settings_path_temp.rename(settings_path)
-    print("[Nix] Disabled updates")
-else:
-    print("[Nix] Disabling updates already done")
+        with settings_path_temp.open("w", encoding="utf-8") as settings_file_temp:
+            json.dump(settings, settings_file_temp, indent=2)
+
+        settings_path_temp.rename(settings_path)
+        print("[Nix] Disabled updates")
+    else:
+        print("[Nix] Disabling updates already done")
+
+    if sys.platform == "darwin":
+        print(f"[Nix] Awaiting latest manifest request at http://localhost:{httpd.server_port}")
+        httpd.handle_request()
+        print("[Nix] Served latest manifest request")
+finally:
+    if sys.platform == "darwin":
+        httpd.server_close()
diff --git a/pkgs/by-name/di/discord/package.nix b/pkgs/by-name/di/discord/package.nix
index b1456b9d5cdc..eecf474762d1 100644
--- a/pkgs/by-name/di/discord/package.nix
+++ b/pkgs/by-name/di/discord/package.nix
@@ -113,8 +113,46 @@ let
   );
 
   disableBreakingUpdates =
+    let
+      manifest = { url, hash }: {
+        full = {
+          inherit url;
+          host_version = hostVersion.version;
+          package_sha256 = builtins.convertHash {
+            inherit hash;
+            toHashFormat = "base16";
+          };
+        };
+        deltas = [ ];
+      };
+
+      moduleManifest =
+        _:
+        {
+          url,
+          hash,
+          version,
+        }:
+        lib.recursiveUpdate (manifest { inherit url hash; }) { full.module_version = version; };
+
+      serveDir = runCommand "discord-pinned-update" { } ''
+        mkdir -p "$out/distributions/app/manifests"
+        echo ${
+          lib.escapeShellArg (
+            builtins.toJSON (
+              manifest source.distro
+              // {
+                modules = builtins.mapAttrs moduleManifest source.modules;
+                required_modules = builtins.attrNames source.modules;
+              }
+            )
+          )
+        } > "$out/distributions/app/manifests/latest"
+      '';
+    in
     runCommand "disable-breaking-updates.py"
       {
+        inherit serveDir;
         pythonInterpreter = python3.interpreter;
         configDirName = lib.toLower binaryName;
         meta.mainProgram = "disable-breaking-updates.py";
