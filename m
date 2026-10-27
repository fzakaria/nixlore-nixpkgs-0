From: "Jorrit van der Heide" <jorrit+git@bw20.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/calibre-web: add options.enableKoboSync
Date: Tue, 27 Oct 2026 09:00:32 +0000
Message-ID: <579591.patch.929859033bce@nixpkgs.nixlore.dev>
In-Reply-To: <579591@nixpkgs.nixlore.dev>
References: <579591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579591/commits/929859033bce5103aecd649b4053c90a800e02c6
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kobo sync needed two things the module couldn't do: the package's
optional kobo dependencies (jsonschema), without which Calibre-Web
never registers its Kobo endpoints, and config_kobo_sync in its
settings table.

enableKoboSync adds the first through the package's own
optional-dependencies.kobo and writes the second on start, like
enableKepubify writes config_kepubifypath. As with that option, false
writes nothing, so a setting saved in the web UI stays.

The VM test gains a node with Kobo sync on: a Kobo token gets the
library's EPUB from the sync endpoint, while the existing node answers
it with 404.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../modules/services/web-apps/calibre-web.nix | 15 ++++-
 nixos/tests/calibre-web.nix                   | 55 +++++++++++++++++--
 2 files changed, 64 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
index b40ecea9b4c6..91df1242a875 100644
--- a/nixos/modules/services/web-apps/calibre-web.nix
+++ b/nixos/modules/services/web-apps/calibre-web.nix
@@ -9,6 +9,16 @@ let
   cfg = config.services.calibre-web;
   dataDir = if lib.hasPrefix "/" cfg.dataDir then cfg.dataDir else "/var/lib/${cfg.dataDir}";
 
+  # Calibre-Web registers its Kobo endpoints only when their Python
+  # dependencies import.
+  package =
+    if cfg.options.enableKoboSync then
+      cfg.package.overridePythonAttrs (old: {
+        dependencies = old.dependencies ++ old.optional-dependencies.kobo;
+      })
+    else
+      cfg.package;
+
   inherit (lib)
     concatStringsSep
     mkEnableOption
@@ -103,6 +113,8 @@ in
 
         enableKepubify = mkEnableOption "kepub conversion support";
 
+        enableKoboSync = mkEnableOption "syncing the library to Kobo e-readers";
+
         enableBookUploading = mkOption {
           type = types.bool;
           default = false;
@@ -144,7 +156,7 @@ in
       let
         appDb = "${dataDir}/app.db";
         gdriveDb = "${dataDir}/gdrive.db";
-        calibreWebCmd = "${cfg.package}/bin/calibre-web -p ${appDb} -g ${gdriveDb}";
+        calibreWebCmd = "${package}/bin/calibre-web -p ${appDb} -g ${gdriveDb}";
 
         settings = concatStringsSep ", " (
           [
@@ -167,6 +179,7 @@ in
             "config_binariesdir = '${cfg.calibrePackage}/bin/'"
           ]
           ++ optional cfg.options.enableKepubify "config_kepubifypath = '${pkgs.kepubify}/bin/kepubify'"
+          ++ optional cfg.options.enableKoboSync "config_kobo_sync = 1"
         );
       in
       {
diff --git a/nixos/tests/calibre-web.nix b/nixos/tests/calibre-web.nix
index 27080e5626ba..0b8342fb6661 100644
--- a/nixos/tests/calibre-web.nix
+++ b/nixos/tests/calibre-web.nix
@@ -4,6 +4,7 @@ let
   port = 3142;
   defaultPort = 8083;
   libraryPath = "/var/lib/test-books";
+  koboToken = "nixostestkobotoken";
 in
 {
   name = "calibre-web";
@@ -26,18 +27,62 @@ in
         };
         environment.systemPackages = [ pkgs.calibre ];
       };
+
+    kobo =
+      { pkgs, ... }:
+      {
+        services.calibre-web = {
+          enable = true;
+          options = {
+            calibreLibrary = libraryPath;
+            enableKoboSync = true;
+          };
+        };
+        environment.systemPackages = [
+          pkgs.calibre
+          pkgs.sqlite
+        ];
+      };
   };
   testScript = ''
     start_all()
 
-    customized.succeed(
-        "mkdir -p ${libraryPath} && calibredb --library-path ${libraryPath} add -e --title test-book"
-    )
-    customized.succeed("systemctl restart calibre-web")
-    customized.wait_for_unit("calibre-web.service")
+    for machine in (customized, kobo):
+      machine.succeed(
+          "mkdir -p ${libraryPath} && calibredb --library-path ${libraryPath} add -e --title test-book"
+      )
+      # The service fails until its library exists, and may hit its start
+      # limit before then.
+      machine.succeed("systemctl reset-failed calibre-web")
+      machine.succeed("systemctl restart calibre-web")
+      machine.wait_for_unit("calibre-web.service")
+
     customized.wait_for_open_port(${toString port})
     customized.succeed(
         "curl --fail -H X-User:admin 'http://localhost:${toString port}' | grep test-book"
     )
+
+    with subtest("Kobo sync is off by default"):
+      status = customized.succeed(
+          "curl -s -o /dev/null -w '%{http_code}' 'http://localhost:${toString port}/kobo/${koboToken}/v1/library/sync'"
+      )
+      assert status == "404", f"expected 404, got {status}"
+
+    with subtest("enableKoboSync serves the library to a Kobo"):
+      kobo.wait_for_open_port(${toString defaultPort})
+      kobo.succeed(
+          "sqlite3 /var/lib/calibre-web/app.db "
+          "\"insert into remote_auth_token (auth_token, user_id, verified, expiration, token_type) "
+          "values ('${koboToken}', 1, 1, '2099-01-01 00:00:00', 1)\""
+      )
+      # A Kobo only gets books in a format it reads, such as EPUB.
+      kobo.succeed(
+          "echo hello > /tmp/kobo-book.txt"
+          " && QT_QPA_PLATFORM=offscreen ebook-convert /tmp/kobo-book.txt /tmp/kobo-book.epub --title kobo-book"
+          " && calibredb --library-path ${libraryPath} add /tmp/kobo-book.epub"
+      )
+      kobo.succeed(
+          "curl --fail 'http://localhost:${toString defaultPort}/kobo/${koboToken}/v1/library/sync' | grep kobo-book"
+      )
   '';
 }
