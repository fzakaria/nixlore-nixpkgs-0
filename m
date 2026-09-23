From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pixelfed: quote string values in `.env`
Date: Wed, 23 Sep 2026 10:51:46 +0000
Message-ID: <566144.patch.81c54d63da7d@nixpkgs.nixlore.dev>
In-Reply-To: <566144@nixpkgs.nixlore.dev>
References: <566144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566144/commits/81c54d63da7df15d0b5ffb03f94a62d42d624f3f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pixelfed reads `.env` with `vlucas/phpdotenv`. The module wrote each value
without quotes, so:

- a value with a space stopped the parser, and setup failed with
  "Encountered unexpected whitespace";
- a `#` started a comment, which cut the value;
- a `$` started a variable reference.

Now the module writes each string value in double quotes, and escapes
`\`, `"`, `$`, and line breaks. Booleans and integers stay as before.

The test sets `APP_NAME` to a value with a space and a `#`, and finds it
on the home page.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/services/web-apps/pixelfed.nix | 15 ++++++++++++++-
 nixos/tests/web-apps/pixelfed/standard.nix   |  8 ++++++--
 2 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 23a63607b8ec..bf70f91a820f 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -37,7 +37,20 @@ let
         imagick
       ]);
   };
-  configFile = pkgs.writeText "pixelfed-env" (lib.generators.toKeyValue { } cfg.settings);
+  # Pixelfed reads `.env` with `vlucas/phpdotenv`. An unquoted value stops at a space, is cut at `#`
+  # and expands `$`. Thus write each string in double quotes, and escape the characters that are
+  # special there.
+  dotenvValue =
+    v:
+    if lib.isString v then
+      "\"${lib.replaceStrings [ "\\" "\"" "$" "\n" "\r" ] [ "\\\\" "\\\"" "\\$" "\\n" "\\r" ] v}\""
+    else
+      lib.generators.mkValueStringDefault { } v;
+  configFile = pkgs.writeText "pixelfed-env" (
+    lib.generators.toKeyValue {
+      mkKeyValue = lib.generators.mkKeyValueDefault { mkValueString = dotenvValue; } "=";
+    } cfg.settings
+  );
   # Management script
   pixelfed-manage = pkgs.writeShellScriptBin "pixelfed-manage" ''
     cd ${pixelfed}
diff --git a/nixos/tests/web-apps/pixelfed/standard.nix b/nixos/tests/web-apps/pixelfed/standard.nix
index cffedd40e2f7..68d6101c1099 100644
--- a/nixos/tests/web-apps/pixelfed/standard.nix
+++ b/nixos/tests/web-apps/pixelfed/standard.nix
@@ -17,7 +17,11 @@
               APP_KEY=adKK9EcY8Hcj3PLU7rzG9rJ6KKTOtYfA
             ''
           );
-          settings."FORCE_HTTPS_URLS" = false;
+          settings = {
+            FORCE_HTTPS_URLS = false;
+            # A value with a space and a `#` needs quotes in `.env`.
+            APP_NAME = "Pixelfed test #1";
+          };
         };
 
         # to prevent getting killed by oom
@@ -39,7 +43,7 @@
     # Wait for HTTP port
     server.wait_for_open_port(80, timeout=1800)
     # Access the homepage.
-    server.succeed("curl -H 'Host: pixelfed.local' http://localhost")
+    server.succeed("curl -H 'Host: pixelfed.local' http://localhost | grep -F 'Pixelfed test #1'")
     # Create an account
     server.succeed("pixelfed-manage user:create --name=test --username=test --email=test@test.com --password=test")
     # Create a OAuth token.
