From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-js: 2.5.317 -> 3.6.1
Date: Thu, 26 Nov 2026 02:35:33 +0000
Message-ID: <593402.patch.b09c34e6ed6c@nixpkgs.nixlore.dev>
In-Reply-To: <593402@nixpkgs.nixlore.dev>
References: <593402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593402/commits/b09c34e6ed6cfcf032f31ed7e705873ae225c9e9
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md        |   1 +
 nixos/modules/services/web-apps/wiki-js.nix |   5 +-
 nixos/tests/wiki-js.nix                     | 178 +++++++++-----------
 pkgs/by-name/wi/wiki-js/package.nix         |  78 ++++++---
 pkgs/by-name/wi/wiki-js/update.sh           |  13 --
 5 files changed, 143 insertions(+), 132 deletions(-)
 delete mode 100755 pkgs/by-name/wi/wiki-js/update.sh

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 8fbafa57b9c2..d3ea36254f11 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -11,6 +11,7 @@
 
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
+- `wiki-js` has been updated to `3.x.x`, which is incompatible with older versions and requires manual migration. See [upstream migration guide](https://docs.js.wiki/setup/upgrade#upgrade-from-2x).
 
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
index 619bd25c5c16..a23e94cc8ee9 100644
--- a/nixos/modules/services/web-apps/wiki-js.nix
+++ b/nixos/modules/services/web-apps/wiki-js.nix
@@ -146,11 +146,12 @@ in
         PrivateTmp = true;
         ExecStartPre = [
           "${lib.getExe' pkgs.coreutils "ln"} -sf ${configFile} /var/lib/${cfg.stateDirectoryName}/config.yml"
-          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js}/server /var/lib/${cfg.stateDirectoryName}"
+          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js}/backend /var/lib/${cfg.stateDirectoryName}"
+          "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js}/blocks /var/lib/${cfg.stateDirectoryName}"
           "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js}/assets /var/lib/${cfg.stateDirectoryName}"
           "${lib.getExe' pkgs.coreutils "ln"} -sf ${pkgs.wiki-js}/package.json /var/lib/${cfg.stateDirectoryName}/package.json"
         ];
-        ExecStart = "${pkgs.lib.getExe pkgs.nodejs-slim} ${pkgs.wiki-js}/server";
+        ExecStart = "${pkgs.lib.getExe pkgs.nodejs-slim_26} ${pkgs.wiki-js}/backend";
       };
     };
   };
diff --git a/nixos/tests/wiki-js.nix b/nixos/tests/wiki-js.nix
index 9129ca688dcc..5b34da745a7f 100644
--- a/nixos/tests/wiki-js.nix
+++ b/nixos/tests/wiki-js.nix
@@ -35,96 +35,71 @@
 
   testScript =
     let
-      payloads.finalize = pkgs.writeText "finalize.json" (
+      payloads.changePassword = pkgs.writeText "changePassword.json" (
         builtins.toJSON {
-          adminEmail = "webmaster@example.com";
-          adminPassword = "notapassword";
-          adminPasswordConfirm = "notapassword";
-          siteUrl = "http://localhost:3000";
-          telemetry = false;
+          newPassword = "12345678";
         }
       );
       payloads.login = pkgs.writeText "login.json" (
-        builtins.toJSON [
-          {
-            operationName = null;
-            extensions = { };
-            query = ''
-              mutation ($username: String!, $password: String!, $strategy: String!) {
-                authentication {
-                  login(username: $username, password: $password, strategy: $strategy) {
-                    responseResult {
-                      succeeded
-                      errorCode
-                      slug
-                      message
-                      __typename
-                    }
-                    jwt
-                    mustChangePwd
-                    mustProvideTFA
-                    mustSetupTFA
-                    continuationToken
-                    redirect
-                    tfaQRImage
-                    __typename
-                  }
-                  __typename
-                }
-              }
-            '';
-            variables = {
-              password = "notapassword";
-              strategy = "local";
-              username = "webmaster@example.com";
-            };
-          }
-        ]
+        builtins.toJSON {
+          username = "admin@example.com";
+          password = "12345678";
+        }
       );
+
       payloads.content = pkgs.writeText "content.json" (
-        builtins.toJSON [
-          {
-            extensions = { };
-            operationName = null;
-            query = ''
-              mutation ($content: String!, $description: String!, $editor: String!, $isPrivate: Boolean!, $isPublished: Boolean!, $locale: String!, $path: String!, $publishEndDate: Date, $publishStartDate: Date, $scriptCss: String, $scriptJs: String, $tags: [String]!, $title: String!) {
-                pages {
-                  create(content: $content, description: $description, editor: $editor, isPrivate: $isPrivate, isPublished: $isPublished, locale: $locale, path: $path, publishEndDate: $publishEndDate, publishStartDate: $publishStartDate, scriptCss: $scriptCss, scriptJs: $scriptJs, tags: $tags, title: $title) {
-                    responseResult {
-                      succeeded
-                      errorCode
-                      slug
-                      message
-                      __typename
-                    }
-                    page {
-                      id
-                      updatedAt
-                      __typename
-                    }
-                    __typename
-                  }
-                  __typename
-                }
-              }
-            '';
-            variables = {
-              content = "# Header\n\nHello world!";
-              description = "";
-              editor = "markdown";
-              isPrivate = false;
-              isPublished = true;
-              locale = "en";
-              path = "home";
-              publishEndDate = "";
-              publishStartDate = "";
-              scriptCss = "";
-              scriptJs = "";
-              tags = [ ];
-              title = "Hello world";
-            };
-          }
-        ]
+        builtins.toJSON {
+          alias = "";
+          allowBacklinks = true;
+          allowComments = true;
+          allowContributions = true;
+          allowGlossaryLinks = true;
+          allowRatings = true;
+
+          content = ''
+            # Header
+
+            Hello world!
+          '';
+
+          description = "Welcome to my wiki!";
+          icon = "mdi:file-document-outline";
+          iconColor = "";
+
+          isBrowsable = true;
+          isSearchable = true;
+          isTemplate = false;
+
+          localeRelations = [ ];
+          password = "";
+          publishEndDate = "";
+          publishStartDate = "";
+          publishState = "published";
+
+          relations = [ ];
+
+          scriptJsLoad = "";
+          scriptJsUnload = "";
+          scriptCss = "";
+
+          showLastEditedBy = true;
+          showSidebar = true;
+          showTags = true;
+          showToc = true;
+
+          tags = [ ];
+          title = "Hello world";
+
+          tocDepth = {
+            min = 1;
+            max = 2;
+          };
+
+          reasonForChange = "";
+          locale = "en";
+          path = "home";
+          editor = "markdown";
+        }
       );
     in
     ''
@@ -133,35 +108,42 @@
       machine.wait_for_open_port(3000)
 
       machine.succeed("curl -sSf localhost:3000")
-
+      site_id = machine.succeed("curl -sSf localhost:3000/_api/bootstrap?hostname=localhost | jq -j .site.id")
+      strategy_id = machine.succeed("curl -sSf localhost:3000/_api/bootstrap?hostname=localhost | jq -j .site.authStrategies[0].id")
       with subtest("Setup"):
+          login_continuation_token = machine.succeed(
+              f"jq --arg strategyid {strategy_id} '.strategyId = $strategyid' ${payloads.login} "
+              + f"| curl -sSf localhost:3000/_api/sites/{site_id}/auth/login -X PUT -d "
+              + "@- -H 'Content-Type: application/json' "
+              + "| jq -j .continuationToken"
+          )
+
           result = machine.succeed(
-              "curl -sSf localhost:3000/finalize -X POST -d "
-              + "@${payloads.finalize} -H 'Content-Type: application/json' "
+              f"jq --arg strategyid {strategy_id} --arg continuationtoken {login_continuation_token} '.strategyId = $strategyid | .continuationToken = $continuationtoken' ${payloads.changePassword} "
+              + f"| curl -d @- -sSf localhost:3000/_api/sites/{site_id}/auth/changePassword -X PUT "
+              + "-H 'Content-Type: application/json' "
               + "| jq .ok | xargs echo"
           )
           assert result.strip() == "true", f"Expected true, got {result}"
 
-          # During the setup the service gets restarted, so we use this
-          # to check if the setup is done.
-          machine.wait_until_fails("curl -sSf localhost:3000")
           machine.wait_until_succeeds("curl -sSf localhost:3000")
 
       with subtest("Base functionality"):
           auth = machine.succeed(
-              "curl -sSf localhost:3000/graphql -X POST "
-              + "-d @${payloads.login} -H 'Content-Type: application/json' "
-              + "| jq '.[0].data.authentication.login.jwt' | xargs echo"
-          ).strip()
+              f"jq --arg strategyid {strategy_id} '.strategyId = $strategyid' ${payloads.login} "
+              + f"| curl -c /tmp/cookies.txt -sSf localhost:3000/_api/sites/{site_id}/auth/login -X PUT -d "
+              + "@- -H 'Content-Type: application/json' "
+              + "| jq -j .ok"
+          )
 
-          assert auth
+          assert auth.strip() == "true", f"Expected true, got {result}"
 
           create = machine.succeed(
-              "curl -sSf localhost:3000/graphql -X POST "
+              f"curl -b /tmp/cookies.txt -sSf localhost:3000/_api/sites/{site_id}/pages -X POST "
               + "-d @${payloads.content} -H 'Content-Type: application/json' "
-              + f"-H 'Authorization: Bearer {auth}' "
-              + "| jq '.[0].data.pages.create.responseResult.succeeded'|xargs echo"
+              + "| jq -j '.ok'"
           )
+
           assert create.strip() == "true", f"Expected true, got {create}"
 
       machine.shutdown()
diff --git a/pkgs/by-name/wi/wiki-js/package.nix b/pkgs/by-name/wi/wiki-js/package.nix
index 0043bb5ff201..f54801c02663 100644
--- a/pkgs/by-name/wi/wiki-js/package.nix
+++ b/pkgs/by-name/wi/wiki-js/package.nix
@@ -1,43 +1,83 @@
 {
   stdenv,
-  fetchurl,
+  nix-update-script,
   lib,
   nixosTests,
+  fetchFromGitHub,
+  npm-lockfile-fix,
+  buildNpmPackage,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "wiki-js";
-  version = "2.5.317";
+  version = "3.6.1";
+  src = fetchFromGitHub {
+    owner = "requarks";
+    repo = "wiki";
+    rev = finalAttrs.version;
+    hash = "sha256-6FUOG53t1Q18fCNCLg7vBrhBop44ypC5sOzPAcIQ+Cs=";
 
-  src = fetchurl {
-    url = "https://github.com/Requarks/wiki-v2/releases/download/v${finalAttrs.version}/wiki-js.tar.gz";
-    hash = "sha256-z2Gfr4GBu/7RVbcbr3RGkIEeIcXlOuHOyphQnnW23Zs=";
+    postFetch = ''
+      ${lib.getExe npm-lockfile-fix} -r $out/frontend/package-lock.json
+    '';
   };
 
-  # Unpack the tarball into a subdir. All the contents are copied into `$out`.
-  # Unpacking into the parent directory would also copy `env-vars` into `$out`
-  # in the `installPhase` which ultimately means that the package retains
-  # references to build tools and the tarball.
-  preUnpack = ''
-    mkdir source
-    cd source
-  '';
+  frontend = buildNpmPackage {
+    inherit (finalAttrs) version src;
+    pname = "${finalAttrs.pname}-frontend";
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+    npmDepsHash = "sha256-+l8UgBaRgs4p26HXDNClX4t5P1jEBZWLR+ofXVF3LYA=";
+
+    dontNpmInstall = true;
+
+    preBuild = ''
+      npm pkg set version="$version"
+      substituteInPlace vite.config.js \
+        --replace-fail "../assets" "${placeholder "out"}/assets"
+    '';
+  };
+
+  blocks = buildNpmPackage {
+    inherit (finalAttrs) version src;
+    pname = "${finalAttrs.pname}-blocks";
+    sourceRoot = "${finalAttrs.src.name}/blocks";
+    npmDepsHash = "sha256-0aBGfzuWBuLcVC5bvx7pJzPMpxH5DvS3Gdm69JHZBoo=";
 
-  sourceRoot = ".";
+    dontNpmInstall = true;
+    npmBuildFlags = [
+      "--"
+      "-d"
+      "${placeholder "out"}/blocks/compiled"
+    ];
+  };
+
+  backend = buildNpmPackage {
+    inherit (finalAttrs) version src;
+    pname = "${finalAttrs.pname}-backend";
+    sourceRoot = "${finalAttrs.src.name}/backend";
+    npmDepsHash = "sha256-lvHbAMLWuGQSEAw0pxP1Xs7niFkeq0iEbGQxEAbXkMA=";
+
+    dontNpmBuild = true;
+
+    preBuild = ''
+      npm pkg set version="$version"
+    '';
+  };
 
-  dontBuild = true;
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-    cp -r . $out
+    mkdir -p $out/blocks
+    cp -r ${finalAttrs.frontend}/assets $out/assets
+    cp -r ${finalAttrs.blocks}/blocks/compiled $out/blocks/compiled
+    cp -r ${finalAttrs.backend}/lib/node_modules/wiki-backend/ $out/backend/
+    cp config.sample.yml $out/config.sample.yml
 
     runHook postInstall
   '';
 
   passthru = {
     tests = { inherit (nixosTests) wiki-js; };
-    updateScript = ./update.sh;
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/wi/wiki-js/update.sh b/pkgs/by-name/wi/wiki-js/update.sh
deleted file mode 100755
index 63015800e691..000000000000
--- a/pkgs/by-name/wi/wiki-js/update.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts
-
-oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion wiki-js" | tr -d '"')"
-latestTag="$(git ls-remote --tags --sort="v:refname" https://github.com/Requarks/wiki.git | tail -1 | awk '{ print $2 }' | sed -E "s,^refs/tags/v(.*)$,\1,")"
-
-targetVersion="${1:-$latestTag}"
-if [ ! "${oldVersion}" = "${targetVersion}" ]; then
-  update-source-version wiki-js "${targetVersion}"
-  nix-build -A wiki-js
-else
-  echo "wiki-js is already up-to-date"
-fi
