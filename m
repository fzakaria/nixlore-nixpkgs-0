From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nextcloud: build from source
Date: Sun, 14 Sep 2025 13:49:15 +0000
Message-ID: <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
In-Reply-To: <442910@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910/commits/92e88666c2468ed0b7382055dc139ddefe628a50
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix            | 272 +++++++++++++---
 pkgs/servers/nextcloud/documentation.nix      |  65 ++++
 pkgs/servers/nextcloud/generate.sh            |  83 +++++
 pkgs/servers/nextcloud/packages/README.md     |   2 +-
 pkgs/servers/nextcloud/packages/generate.sh   |  14 -
 .../nextcloud/packages/nc-versions.nix        |  19 --
 pkgs/servers/nextcloud/versions.json          | 291 ++++++++++++++++++
 7 files changed, 677 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/servers/nextcloud/documentation.nix
 create mode 100755 pkgs/servers/nextcloud/generate.sh
 delete mode 100755 pkgs/servers/nextcloud/packages/generate.sh
 delete mode 100644 pkgs/servers/nextcloud/packages/nc-versions.nix
 create mode 100644 pkgs/servers/nextcloud/versions.json

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 6873dff38f88..831bd6a6b3fd 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -1,50 +1,252 @@
 {
   lib,
   stdenvNoCC,
-  fetchurl,
   nixosTests,
   cacert,
   caBundle ? "${cacert}/etc/ssl/certs/ca-bundle.crt",
   nextcloud31Packages,
   nextcloud32Packages,
+  buildNpmPackage,
+  fetchFromGitHub,
+  php,
+  pkg-config,
+  pixman,
+  cairo,
+  pango,
+  jq,
+  buildNextcloudApp,
+  writeText,
+  callPackage,
 }:
-
 let
   generic =
     {
       version,
-      hash,
+      hashes,
+      extraApps,
       eol ? false,
       extraVulnerabilities ? [ ],
       packages,
     }:
-    stdenvNoCC.mkDerivation rec {
-      pname = "nextcloud";
-      inherit version;
-
-      src = fetchurl {
-        url = "https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2";
-        inherit hash;
+    let
+      fetchNextcloudRepo =
+        {
+          name,
+          version,
+          hash,
+        }:
+        fetchFromGitHub {
+          name = "${name}-source";
+          owner = "nextcloud";
+          repo = name;
+          tag = "v${version}";
+          fetchSubmodules = true;
+          inherit hash;
+        };
+      src = fetchNextcloudRepo {
+        inherit version;
+        name = "server";
+        inherit (hashes.server) hash;
       };
+      dist = buildNpmPackage {
+        inherit
+          version
+          src
+          ;
+        pname = "nextcloud-server-dist";
+        inherit (hashes.server) npmDepsHash;
+        makeCacheWritable = true;
+        PUPPETEER_SKIP_DOWNLOAD = 1;
+        CYPRESS_INSTALL_BINARY = 0;
 
-      passthru = {
-        tests = lib.filterAttrs (
-          key: _: (lib.hasSuffix (lib.versions.major version) key)
-        ) nixosTests.nextcloud;
-        inherit packages;
+        postPatch = ''
+          rm -rf Makefile
+        '';
+
+        installPhase = ''
+          mkdir $out
+          cp -r dist/. $out
+        '';
+      };
+      skeleton = fetchNextcloudRepo rec {
+        inherit version;
+        name = "example-files";
+        inherit (hashes.${name}) hash;
       };
+      documentation = callPackage ./documentation.nix {
+        inherit version;
+        inherit (hashes.documentation) hash;
+      };
+      apps = lib.genAttrs extraApps (
+        app:
+        let
+          src = fetchNextcloudRepo {
+            inherit version;
+            name = app;
+            inherit (hashes.${app}) hash;
+          };
+        in
+        buildNextcloudApp (
+          {
+            inherit src version;
+            pname = "nextcloud-${app}";
+            license = lib.licenses.agpl3Plus;
+            changelog = "https://nextcloud.com/changelog/#${lib.replaceStrings [ "." ] [ "-" ] version}";
+            description = "Nextcloud ${app} app";
+            homepage = "https://github.com/nextcloud/${app}";
+          }
+          // lib.optionalAttrs (hashes.${app} ? "npmDepsHash") { inherit (hashes.${app}) npmDepsHash; }
+          // lib.optionalAttrs (hashes.${app} ? "vendorHash") { inherit (hashes.${app}) vendorHash; }
+          // lib.optionalAttrs (app == "files_pdfviewer") {
+            npmNativeBuildInputs = [
+              pkg-config
+            ];
+
+            npmBuildInputs = [
+              pixman
+              cairo
+              pango
+            ];
+
+            # Removes https://github.com/nextcloud/files_pdfviewer/blob/master/pdfjs-get.js, which tries to download files at build time.
+            npmPostPatch = ''
+              ${lib.getExe jq} "del(.scripts.prebuild)" package.json > tmp.json
+              mv tmp.json package.json
+            '';
+          }
+          // lib.optionalAttrs (app == "password_policy") {
+            # Common password lists
+            extraFiles = [ "lists" ];
+          }
+        )
+      );
+    in
+    stdenvNoCC.mkDerivation rec {
+      pname = "nextcloud-server";
+      inherit version src;
 
       postPatch = ''
+        rm Makefile
         cp ${caBundle} resources/config/ca-bundle.crt
       '';
 
+      buildPhase = ''
+        rm -r core/{src,.l10nignore} apps/*/{src,l10n/.gitkeep} 3rdparty/{.github,.gitignore,README.md}
+
+        rm -r core/skeleton
+        mkdir core/skeleton
+        cp -r ${skeleton}/. core/skeleton
+        cp "${documentation}/Nextcloud Manual.pdf" core/skeleton
+
+        rm -r core/doc/user
+        ln -s ${documentation}/user core/doc/user
+        rm -r core/doc/admin
+        ln -s ${documentation}/admin core/doc/admin
+
+        rm -r dist
+        ln -s ${dist} dist
+
+        ${lib.getExe php} ${writeText "generation-version.php" ''
+          <?php
+          declare(strict_types=1);
+          require('${src}/version.php');
+          $content = ["<?php"];
+          ${lib.concatStringsSep "\n" (
+            map (var: "$content[] = '$" + var + " = ' . var_export($" + var + ", true) . ';';") [
+              "OC_Version"
+              "OC_VersionString"
+              "OC_VersionCanBeUpgradedFrom"
+              "vendor"
+            ]
+          )}
+          $content[] = '$OC_Build = "nixpkgs ${version}";';
+          $content[] = '$OC_Edition = "";';
+          $content[] = '$OC_Channel = "stable";';
+          file_put_contents('version.php', implode("\n", $content));
+        ''}
+      '';
+
       installPhase = ''
-        runHook preInstall
-        mkdir -p $out/
-        cp -R . $out/
-        runHook postInstall
+        mkdir $out
+
+        cp -r ${
+          lib.concatStringsSep " " [
+            ".htaccess"
+            ".user.ini"
+            "3rdparty"
+            "config"
+            "console.php"
+            "core"
+            "cron.php"
+            "dist"
+            "index.html"
+            "index.php"
+            "lib"
+            "occ"
+            "ocs"
+            "ocs-provider"
+            "public.php"
+            "remote.php"
+            "resources"
+            "robots.txt"
+            "status.php"
+            "themes"
+            "version.php"
+          ]
+        } $out
+
+        for dir in apps/*; do
+          app=$(basename $dir)
+          # This app is only for development purposes
+          if [[ "$app" == "testing" ]]; then
+            continue
+          fi
+
+          pushd $dir
+          mkdir -p $out/apps/$app
+          cp -r appinfo lib $out/apps/$app
+          if [ ! -f .noopenapi ]; then
+            cp openapi*.json $out/apps/$app
+          fi
+          ${lib.concatStringsSep "\n" (
+            map
+              (entry: ''
+                if [ -e ${entry} ]; then
+                  cp -r ${entry} $out/apps/$app
+                fi
+              '')
+              [
+                "3rdparty"
+                "ajax"
+                "composer" # These are only autoloaders and not dependencies, so it's fine to not build them from source
+                "css"
+                "img"
+                "js"
+                "l10n"
+                "templates"
+              ]
+          )}
+          if [[ "$app" == "settings" ]]; then
+            cp -r data $out/apps/$app
+          fi
+          if [[ "$app" == "theming" ]]; then
+            cp -r fonts $out/apps/$app
+          fi
+          popd
+        done
+
+        ${lib.concatStringsSep "\n" (
+          lib.mapAttrsToList (name: path: "ln -s ${path} $out/apps/${name}") apps
+        )}
       '';
 
+      passthru = {
+        tests = lib.filterAttrs (
+          key: _: (lib.hasSuffix (lib.versions.major version) key)
+        ) nixosTests.nextcloud;
+        inherit packages;
+      };
+
       meta = {
         changelog = "https://nextcloud.com/changelog/#${lib.replaceStrings [ "." ] [ "-" ] version}";
         description = "Sharing solution for files, calendars, contacts and more";
@@ -56,20 +258,20 @@ let
           extraVulnerabilities ++ (lib.optional eol "Nextcloud version ${version} is EOL");
       };
     };
-in
-{
-  nextcloud31 = generic {
-    version = "31.0.12";
-    hash = "sha256-spCJ0KvDkY9z8r4tdWhbjXALj9i+9BYpfyVDQyXwnDY=";
-    packages = nextcloud31Packages;
+  versions = builtins.fromJSON (builtins.readFile ./versions.json);
+  packages = {
+    "31" = nextcloud31Packages;
+    "32" = nextcloud32Packages;
   };
-
-  nextcloud32 = generic {
-    version = "32.0.3";
-    hash = "sha256-m3GslskQtKNQ2Ya9OpLqBvAqFh+lhjNLVth9isr8YtQ=";
-    packages = nextcloud32Packages;
-  };
-
-  # tip: get the sha with:
-  # curl 'https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha256'
-}
+in
+lib.mapAttrs' (
+  version: values:
+  let
+    major = builtins.elemAt (lib.splitString "." version) 0;
+  in
+  lib.nameValuePair "nextcloud${major}" (generic {
+    inherit version;
+    inherit (versions.${version}) hashes extraApps;
+    packages = packages.${major};
+  })
+) versions
diff --git a/pkgs/servers/nextcloud/documentation.nix b/pkgs/servers/nextcloud/documentation.nix
new file mode 100644
index 000000000000..9fecbc1534d3
--- /dev/null
+++ b/pkgs/servers/nextcloud/documentation.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  python3,
+  version,
+  hash,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "nextcloud-documentation";
+  inherit version;
+
+  src = fetchFromGitHub {
+    inherit hash;
+    owner = "nextcloud";
+    repo = "documentation";
+    tag = "v${version}";
+    fetchSubmodules = true; # TODO: Only needed for 31, can be removed later
+  };
+
+  nativeBuildInputs = with python3.pkgs; [
+    sphinx
+    sphinx-rtd-theme
+    sphinx-rtd-dark-mode
+    sphinx-copybutton
+    sphinx-notfound-page
+    sphinx-toolbox
+    sphinxcontrib-mermaid
+  ];
+
+  postPatch = ''
+    patchShebangs --build build/change_file_extension.sh
+  '';
+
+  buildPhase = ''
+    # The default copyright notice uses the current year at build time, but this does not work as intended in nix.
+    echo "copyright = 'Nextcloud GmbH and Nextcloud contributors'" >> conf.py
+
+    pushd user_manual
+    make html-allow-warnings-lang-en
+    make pdf
+    rm -r _build/html/en/{_sources,.buildinfo}
+    popd
+
+    pushd admin_manual
+    make html-release
+    rm -r _build/html/release/.buildinfo
+    popd
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp -r user_manual/_build/html/en $out/user
+    cp -r user_manual/_build/pdf/NextcloudUserManual.pdf "$out/Nextcloud Manual.pdf"
+    cp -r admin_manual/_build/html/release $out/admin
+  '';
+
+  meta = {
+    description = "User and admin documentation for Nextcloud";
+    homepage = "https://docs.nextcloud.com";
+    teams = [ lib.teams.nextcloud ];
+    license = lib.licenses.cc-by-30;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/servers/nextcloud/generate.sh b/pkgs/servers/nextcloud/generate.sh
new file mode 100755
index 000000000000..bbd04d4914e8
--- /dev/null
+++ b/pkgs/servers/nextcloud/generate.sh
@@ -0,0 +1,83 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=../../.. -i bash -p jq nc4nix nix-prefetch-github prefetch-npm-deps curl php.packages.composer gnused php
+
+export composerNoDev=true
+export composerNoPlugins=true
+export composerNoScripts=true
+export composerStrictValidation=false
+
+tmp="$(mktemp -d)"
+
+cp ../../build-support/php/builders/v2/hooks/composer-vendor-hook.sh "$tmp/composer-vendor-hook.sh"
+sed -i "s#@phpScriptUtils@#../../build-support/php/builders/v2/hooks/php-script-utils.bash#" "$tmp/composer-vendor-hook.sh"
+source "$tmp/composer-vendor-hook.sh"
+
+set -euxo pipefail
+
+curl --fail https://raw.githubusercontent.com/nextcloud-releases/updater_server/refs/heads/master/config/config.php -o "$tmp/config.php"
+versions=($(echo "<?php print_r(json_encode(require_once '$tmp/config.php', JSON_THROW_ON_ERROR));"  | php | jq -r ".stable | with_entries(select(.key == \"31\" or .key == \"32\")) | map(.\"100\".latest) | sort | join(\" \")"))
+
+echo "{}" > versions.json
+
+for version in "${versions[@]}"; do
+  tmp="$(mktemp -d)"
+
+  repos=(documentation example-files server)
+
+  git clone --depth 1 --branch "v$version" --recursive "https://github.com/nextcloud/server.git" "$tmp/server"
+
+  apps=()
+  for app in $(jq -r -c '.shippedApps.[]' "$tmp/server/core/shipped.json"); do
+      # The source of the support app is not publicly available
+      if [ ! -d "$tmp/server/apps/$app" ] && [[ "$app" != "support" ]]; then
+        apps+=("$app")
+      fi
+  done
+
+  jq -r ".\"$version\".extraApps=\$ARGS.positional" versions.json --args "${apps[@]}" > "$tmp/versions.json"
+  mv "$tmp/versions.json" versions.json
+
+  repos+=("${apps[@]}")
+
+  for repo in "${repos[@]}"; do
+    if [[ "$repo" != "server" ]]; then
+      git clone --depth 1 --branch "v$version" --recursive "https://github.com/nextcloud/$repo.git" "$tmp/$repo"
+    fi
+    find "$tmp/$repo" -name .git -print0 | xargs -0 rm -rf
+
+    jq -r ".\"$version\".hashes.\"$repo\".hash=\"$(nix-hash --type sha256 --sri "$tmp/$repo")\"" versions.json > "$tmp/versions.json"
+    mv "$tmp/versions.json" versions.json
+
+    if [ -f "$tmp/$repo/package-lock.json" ]; then
+      jq -r ".\"$version\".hashes.\"$repo\".npmDepsHash=\"$(prefetch-npm-deps "$tmp/$repo/package-lock.json")\"" versions.json > "$tmp/versions.json"
+      mv "$tmp/versions.json" versions.json
+    fi
+
+    if [ -f "$tmp/$repo/composer.lock" ]; then
+      export out="$(mktemp -d -u)"
+      export composerLock="$tmp/$repo/composer.lock"
+      pushd "$(mktemp -d)"
+      cp -r "$tmp/$repo/lib" "$tmp/$repo/composer.json" .
+      composerVendorConfigureHook
+      composerVendorBuildHook
+      composerVendorCheckHook
+      composerVendorInstallHook
+      popd
+      hash="$(nix-hash --type sha256 --sri "$out")"
+      jq -r ".\"$version\".hashes.\"$repo\".vendorHash=\"$hash\"" versions.json > "$tmp/versions.json"
+      mv "$tmp/versions.json" versions.json
+    fi
+  done
+done
+
+# Update apps
+(
+  export NEXTCLOUD_VERSIONS=$(jq -r 'keys|join(",")' versions.json)
+
+  cd packages
+
+  APPS=`cat nextcloud-apps.json | jq -r 'keys|.[]' | sed -z 's/\n/,/g;s/,$/\n/'`
+
+  nc4nix -apps $APPS
+  rm *.log
+)
diff --git a/pkgs/servers/nextcloud/packages/README.md b/pkgs/servers/nextcloud/packages/README.md
index 93d1436b25b2..640e661c84fc 100644
--- a/pkgs/servers/nextcloud/packages/README.md
+++ b/pkgs/servers/nextcloud/packages/README.md
@@ -3,7 +3,7 @@
 To regenerate the nixpkgs nextcloudPackages set, run:
 
 ```
-./generate.sh
+../generate.sh
 ```
 
 After that you can commit and submit the changes in a pull request.
diff --git a/pkgs/servers/nextcloud/packages/generate.sh b/pkgs/servers/nextcloud/packages/generate.sh
deleted file mode 100755
index b97673a54eee..000000000000
--- a/pkgs/servers/nextcloud/packages/generate.sh
+++ /dev/null
@@ -1,14 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=../../../.. -i bash -p nc4nix jq
-
-set -e
-set -u
-set -o pipefail
-set -x
-
-export NEXTCLOUD_VERSIONS=$(nix-instantiate --eval -E 'import ./nc-versions.nix {}' -A e)
-
-APPS=`cat nextcloud-apps.json | jq -r 'keys|.[]' | sed -z 's/\n/,/g;s/,$/\n/'`
-
-nc4nix -apps $APPS
-rm *.log
diff --git a/pkgs/servers/nextcloud/packages/nc-versions.nix b/pkgs/servers/nextcloud/packages/nc-versions.nix
deleted file mode 100644
index 25d2ae1d931d..000000000000
--- a/pkgs/servers/nextcloud/packages/nc-versions.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-# Source: https://git.helsinki.tools/helsinki-systems/nc4nix/-/raw/main/nc-versions.nix
-# Licensed under: MIT
-
-# this file is used to figure out which versions of nextcloud we have in nixpkgs
-{
-  pkgs ? import ../../../.. { },
-  lib ? pkgs.lib,
-}:
-let
-  n = lib.mapAttrsToList (_: v: v.version) (
-    lib.filterAttrs (
-      k: v: builtins.match "nextcloud[0-9]+" k != null && (builtins.tryEval v.version).success
-    ) pkgs
-  );
-in
-{
-  inherit n;
-  e = lib.concatStringsSep "," n;
-}
diff --git a/pkgs/servers/nextcloud/versions.json b/pkgs/servers/nextcloud/versions.json
new file mode 100644
index 000000000000..b84f045b0f16
--- /dev/null
+++ b/pkgs/servers/nextcloud/versions.json
@@ -0,0 +1,291 @@
+{
+  "31.0.12": {
+    "extraApps": [
+      "activity",
+      "app_api",
+      "bruteforcesettings",
+      "circles",
+      "files_downloadlimit",
+      "files_pdfviewer",
+      "firstrunwizard",
+      "logreader",
+      "nextcloud_announcements",
+      "notifications",
+      "password_policy",
+      "photos",
+      "privacy",
+      "recommendations",
+      "related_resources",
+      "serverinfo",
+      "survey_client",
+      "suspicious_login",
+      "text",
+      "twofactor_nextcloud_notification",
+      "twofactor_totp",
+      "viewer"
+    ],
+    "hashes": {
+      "documentation": {
+        "hash": "sha256-Z6MtV3iE6PPmKAPNcEzpmKqHZyoUaqaletv3F5tFvA4="
+      },
+      "example-files": {
+        "hash": "sha256-jq5uInl+2FKJTYJoztV61HsVPWK07S1fthA8mq9pwbw="
+      },
+      "server": {
+        "hash": "sha256-IvtYdauaORELreb+rQoL0EfyHOZfUhM0LHQ62mU2SRE=",
+        "npmDepsHash": "sha256-ES4VhaoAo9hCn63MqJb/C5MqKU2rcxxNjUp6o4FSKoc=",
+        "vendorHash": "sha256-D20dG+KGOkNWj6j1oyWFafLGrpgqJFUPi+pQCvT+Xy4="
+      },
+      "activity": {
+        "hash": "sha256-mnUZipPWi0oLI3Zx3X7nytF95344hcCJ0/UioWX7M6A=",
+        "npmDepsHash": "sha256-2xtS+07iK4oqL7S8/HrFJw/vKET0B5tS6h8HiVpNdbI=",
+        "vendorHash": "sha256-4iBOM9sAIimUFvcsrr2JPrX1azV3ZhLOC4xe/PPSj1Y="
+      },
+      "app_api": {
+        "hash": "sha256-BHERN5fq+137cA7mReHLzRavVcaVLBvDVTr3hlFXZKc=",
+        "npmDepsHash": "sha256-dO2NeKLM8K93LOSYBYdL6RmLIiTBWZoE/7WegvvLW/g=",
+        "vendorHash": "sha256-Rk2/jdyTVjC8agtWNVD5xgL1Qgt6t5Ot3WSfb0K/Q7w="
+      },
+      "bruteforcesettings": {
+        "hash": "sha256-aX5oiHsNLzRy0ACuCzQj9xDbbW5FVNy9/RRFWOyPyQY=",
+        "npmDepsHash": "sha256-Tx+XqHGvRfQF1rJ0iMXh9rzRSh5HCM0XAJ9sZXRk2/s=",
+        "vendorHash": "sha256-jmBQqQRaGidIAoglVjTzk0fC10OVEx4zBWomc/Ann0Q="
+      },
+      "circles": {
+        "hash": "sha256-9BBRo5UGg5fsvFg2l72xF80t3Gc1oZJa5ahTNA5EQTk=",
+        "vendorHash": "sha256-O0QPWSqTGovGe5gimIGlKF6UWmjrq+YRiWYaDsWaH2g="
+      },
+      "files_downloadlimit": {
+        "hash": "sha256-wkQ9AGAQhNx0dQeZi/rbQIE8KZ1Kcp3LnxYgX/84VoE=",
+        "npmDepsHash": "sha256-RqN+g2D8ALkW9oBQrLAxlXyJZEXf26sXkuIj52L+uQM=",
+        "vendorHash": "sha256-dlr4loI6yNzmsrfoH9ZHLteED7b2jW3gelT+x8u1aTA="
+      },
+      "files_pdfviewer": {
+        "hash": "sha256-Jwn9Ochg8BTa1IKy1xFwpqbYd4oIEdGctJBD0ooigeQ=",
+        "npmDepsHash": "sha256-Qf2q6lHR9aZGIro+VPSKMZhyQPO24o6yANqHYlhj03A=",
+        "vendorHash": "sha256-cfxXcIDCE9B9x7ym76aGyTjp4dXPHsWSEqo5cwIsmc4="
+      },
+      "firstrunwizard": {
+        "hash": "sha256-7gpGJeEplRC17WycIv11H/4+rWHcbl1QvnP8YSf2I1E=",
+        "npmDepsHash": "sha256-9eTHmkaS1dcwdj2J+FbMrxEhUC+ZRIqlwFA2Vn19PbM=",
+        "vendorHash": "sha256-8A+9T/KM3Mh0qzeyvJap/aTlbqlE34Ibm0XOoiBTVUY="
+      },
+      "logreader": {
+        "hash": "sha256-t6LHCcT8ZPLs4YRxMVl7YXMd1PQLodo2stegNjxyFfA=",
+        "npmDepsHash": "sha256-Nug5rRQ53IZ0Ai2tRkf7LaQ8YHuKlyw9d8NMCpRWQnE=",
+        "vendorHash": "sha256-/rSJ6MEX+8tzAIEAzdtfYojKwZpN988UWH9iZS4z0ZA="
+      },
+      "nextcloud_announcements": {
+        "hash": "sha256-Ne++SNUQgn6/OOdwvXYi0o/3Vvzm8ScPNUbAWNcjBnk=",
+        "vendorHash": "sha256-VIQgq9QZ3lbnrbNt3f0yHmhx7H0ks6VWgMKDE3JSAEM="
+      },
+      "notifications": {
+        "hash": "sha256-KSrATy6Dy64BRjg3IjtX0whSpHR4NMdf/Vhrxe8eNLU=",
+        "npmDepsHash": "sha256-yRyiafYd/QuCKclh8LjmkFAGcHIL0Ld9pcwVfiP+FQ0=",
+        "vendorHash": "sha256-UlJQ4wzEpcJZMFHq0cK8RwDVpNXMyreSqx1pHPcqJ1o="
+      },
+      "password_policy": {
+        "hash": "sha256-rJ69B2S5Q7tsB/rwWgm0ojGunXaBuFvwwE8s9/zeF6U=",
+        "npmDepsHash": "sha256-EQemO8VjN4snbusS3LMPXyJofFSG641fOQ20sriB+MA=",
+        "vendorHash": "sha256-cQwP6AZbxZTjhoNC2GC6Ub/kcHMLl2G1sB7M8yw/GJY="
+      },
+      "photos": {
+        "hash": "sha256-2pcxjPiwCDXvEGLOyuyD4jsBPJdhRVnmaDd+cMdF5yg=",
+        "npmDepsHash": "sha256-zjg+SQEVHtgd3dowhhgdtlm+SL0phnokCwpmW9FcGHg=",
+        "vendorHash": "sha256-a0kGslVWInnwLJspKRt0cxtliArBMLvmNrZXzMQlvxs="
+      },
+      "privacy": {
+        "hash": "sha256-dpaN7hFUWv1kIXm04/p+0DG8hO9zdfTPpaOaNCBh/Ak=",
+        "npmDepsHash": "sha256-6XttrIpyIvRW2lz4V5YJzTAu6Gg9GQNE/njfvGSYej0=",
+        "vendorHash": "sha256-3MYjSI4vkW8zhufxt3lrd6o2Pg4FMzsUxjLm0SnBgGc="
+      },
+      "recommendations": {
+        "hash": "sha256-W3WpWJvbQto3eqtPux20DFAvS8gq0Qo/e46spRHHdPg=",
+        "npmDepsHash": "sha256-VUiMEkPcAjeLjKiSWHnXIhywg4787XPpLoTVsAxelwY=",
+        "vendorHash": "sha256-8i9fgk+ojFga/0SYnJB/j2JYqosW6k1F9ph+UuelwZk="
+      },
+      "related_resources": {
+        "hash": "sha256-lJrNF8VUAbVe53si6Ne0TYN9xEpTEDkEP9wdcvzoe+4=",
+        "npmDepsHash": "sha256-IYhHDMoLVwWZoWlDVGsrO9qJU3hAUSccdDVIxzzsJBE=",
+        "vendorHash": "sha256-+lH5BbV60YyXMdWWb74u/PvMobHVMNv+j84SD7TVdWk="
+      },
+      "serverinfo": {
+        "hash": "sha256-cz/InVg7s39EzIJKl+kTbwSjvr9NRUGszKY2SOK2aA0=",
+        "vendorHash": "sha256-m4LGfvdn2y5lkUEkUHkFxgljLMNJR+7IWAiabsQ6EcY="
+      },
+      "survey_client": {
+        "hash": "sha256-YTbaoWudoiOSoay64myulmD7/lFedgw7Z1LU7YRXUpQ=",
+        "vendorHash": "sha256-57I7SW3s01ZIy2clCDE3803lFev+8qI02+QqoVJhPZs="
+      },
+      "suspicious_login": {
+        "hash": "sha256-1GhZIyhlUhTk8O2yUxya1MpZ/QCSW64pb0IkdupyW2E=",
+        "vendorHash": "sha256-J5vSSIH8NXLBA2dfSWV5a1dtonIhUW1rh3VReuHobWs="
+      },
+      "text": {
+        "hash": "sha256-zkHi2BOPti1sL0TxVZfnoaA/QsySNq0RN99BwPHpZI8=",
+        "npmDepsHash": "sha256-dBrPQCePxTaS3XC7cH2KV88NA/6OM0mbj0J7i4Ov7YY=",
+        "vendorHash": "sha256-svMp3mqquqLVqbYL1IfqtaMd/gaL+ykij8IzI9uLLTQ="
+      },
+      "twofactor_nextcloud_notification": {
+        "hash": "sha256-NQO3PXQ1yKj93Yu27zhCIbT4cqhdZarNHoh/S7dkDng=",
+        "npmDepsHash": "sha256-8eBz1ewFbQ7IooJj1bkCO9oZ1JczErFxq5f9fW30gGU=",
+        "vendorHash": "sha256-9vq4fBdVNx3nM2AOLhu4dELmwpo+YZwDogbfLoZHJWc="
+      },
+      "twofactor_totp": {
+        "hash": "sha256-71AunkLZ2YS6cp2JptuHG67Ms1knAB0THVNvJwr80wQ=",
+        "npmDepsHash": "sha256-x96uC9mW3KNsWEpK6toHD58hblHnV8IAR3UBDyFCtZ8=",
+        "vendorHash": "sha256-7ARzPBQ1CcHnz1YxuiaBcQx0yPIQrogGLmDPxonIErI="
+      },
+      "viewer": {
+        "hash": "sha256-3Doi5Lif/tHN5wnUlUz3Ju1v7PqpcQ96ROpG6m6CORw=",
+        "npmDepsHash": "sha256-LytiJyx3vA5F4Edr+Av3VakEABLWvAvZ+jxt6M1cqSM=",
+        "vendorHash": "sha256-ey9dE+V66oRN60teNWvgDUOYW7LOH49SbyJ/KJDEeKI="
+      }
+    }
+  },
+  "32.0.3": {
+    "extraApps": [
+      "activity",
+      "app_api",
+      "bruteforcesettings",
+      "circles",
+      "files_downloadlimit",
+      "files_pdfviewer",
+      "firstrunwizard",
+      "logreader",
+      "nextcloud_announcements",
+      "notifications",
+      "password_policy",
+      "photos",
+      "privacy",
+      "recommendations",
+      "related_resources",
+      "serverinfo",
+      "survey_client",
+      "suspicious_login",
+      "text",
+      "twofactor_nextcloud_notification",
+      "twofactor_totp",
+      "viewer"
+    ],
+    "hashes": {
+      "documentation": {
+        "hash": "sha256-1sKi+OK280eNzeWCqjVpar/C/SpqRuOeIkSChlXqTBI="
+      },
+      "example-files": {
+        "hash": "sha256-RrVe58mr3ztdwllHQHWiSxzSEkoT7hwvapUsm1/Gwbw="
+      },
+      "server": {
+        "hash": "sha256-Xgz10Lbav3x8c8ezai0H+bABfkVVICCYdvDEHkwH9i8=",
+        "npmDepsHash": "sha256-00YHpFljX4WSx9Ixkc69Dcsdgg66mCteIs4PH3et6fU=",
+        "vendorHash": "sha256-1rEe3yFT6TwGhRZxQZpZ2rPiTHxIGjXNnpn5GzAuUUE="
+      },
+      "activity": {
+        "hash": "sha256-PGDcxewgjg/DEl5ImQka92qeQ+jabMvVKD5x5+c67XQ=",
+        "npmDepsHash": "sha256-0EGTMgGeSxWonivdYfJYlOHvAOcNupibUWsOdHzrsbk=",
+        "vendorHash": "sha256-Hnzt/GdpwndruyYMU83Rlv9qSEVsXw3bch6/SMc0SKc="
+      },
+      "app_api": {
+        "hash": "sha256-0M9hLbj/jI0sAPXiSUeMdfoR60FHVtttk6z/LGc46i8=",
+        "npmDepsHash": "sha256-rDYk74y7CAnbcvc+YsUFYtquTRX3418U9SuSbfZxqJQ=",
+        "vendorHash": "sha256-V/uR4V2gY9AawGCSvgxEBMxuW0Zx/BotvIQf+NmWAlE="
+      },
+      "bruteforcesettings": {
+        "hash": "sha256-0gtlM/cjR8d4x7uSg2O4JhubTw7v64g+V/eWQ0JyffY=",
+        "npmDepsHash": "sha256-5ncR1DVyxAYQ1JMvVFqL6g9ZVezPm0NBwQgAqpGxLzg=",
+        "vendorHash": "sha256-3G/FupP2NTS39hT5fYuNen+ns7S7CoZR3PzbullPnQ8="
+      },
+      "circles": {
+        "hash": "sha256-I+Qny0mJ9PR0qdiRZDGtFDRd8zjhtA+Wr0yLivkK1b0=",
+        "npmDepsHash": "sha256-NDb8PXqWu1OUhVonkdkEuRKG7eQrLDy8pd3N1DZmU20=",
+        "vendorHash": "sha256-u8209gD8hWMRn5uEnXTuuPI2BqmBLyFQLsrfZtttBZQ="
+      },
+      "files_downloadlimit": {
+        "hash": "sha256-QXcLXOA+IDTxR0spqW2obC64OQBwn5AywuagZqckdoQ=",
+        "npmDepsHash": "sha256-Rlbie9DnzHvDQVFy+4OYhek2Tu//2TamhE27xDOBk1c=",
+        "vendorHash": "sha256-SJCqLvlY8j80oYNhvBwIvaIhQ5+kaNFb4rVnHlCqhDE="
+      },
+      "files_pdfviewer": {
+        "hash": "sha256-M8ejkWGuxhsy2dMBdqSDwfRA0hI6qPL1VhYoDH5tQR4=",
+        "npmDepsHash": "sha256-aV3gNdSTGX43QGZh/fIUnz6B6LHQ7rjMo2y4WSpcHYA=",
+        "vendorHash": "sha256-MwtZq30Wgq2NjIJEE0REe3uCZHtLoNQL50OupOmds9w="
+      },
+      "firstrunwizard": {
+        "hash": "sha256-xC8aLxp4yxWtmnZ5fLvHTc81VnhdFimqAV7IOOigadQ=",
+        "npmDepsHash": "sha256-Kfr2jqmpqXdGf6oXZCbS5EyvzIfCPidz3A8VDAsPfN0=",
+        "vendorHash": "sha256-nHjO4yoMcjbR1VnnFUyucb5AfvdnEPGPH9jwCwT/6VE="
+      },
+      "logreader": {
+        "hash": "sha256-TAaJ3AdC8RkSMIcwyuYCfBoR1tRmSunzcpCLRJhgEFM=",
+        "npmDepsHash": "sha256-geiDSGFy/UlCk032i6QyNsnDFMMSrzC6i8/SXRwCJEw=",
+        "vendorHash": "sha256-Hryr6ZoaJinSGo8VY0qpFbCWV17ohlnGvG2/RdnpxVs="
+      },
+      "nextcloud_announcements": {
+        "hash": "sha256-ToUNAEKo8EtOFLRd1uIwQ2NnJhR3Qo+VhDgLiZgXbps=",
+        "vendorHash": "sha256-Qi5ZLFPmBSCnIJ+IwYHaRYGN5aNlGUryzbyqpJwPsvY="
+      },
+      "notifications": {
+        "hash": "sha256-+/UaodmJy70VQX8f7EDUSALU7d8rgV7wTKdPt0Q7fEM=",
+        "npmDepsHash": "sha256-+S5PVLM9+TurY+e7iy1jd23fuYsICtT/n+KqOr9QMMM=",
+        "vendorHash": "sha256-I4y2OICn3RtzecPW82cbETY9a/K1WSbKuRzh0qF7Olw="
+      },
+      "password_policy": {
+        "hash": "sha256-2rC2AJ+MhPwFq6SvnqR21+ArwkI1ceD+iX2Uf6ptZZw=",
+        "npmDepsHash": "sha256-qfZL7OiaPmvytnRPXLRgWn1m7jy05UxZyQxPfntk03U=",
+        "vendorHash": "sha256-aVx2+R+pnmoeVro+PK9fmAglZ3/gBn9ZwySueUqLt8o="
+      },
+      "photos": {
+        "hash": "sha256-Hl5ngkW0DRZr4hZdMNcGUY5dV9/3b0QKLenoR9Mzc9c=",
+        "npmDepsHash": "sha256-6JGuxmdRB/Mzb6xRYDLVG3s0ddOrqtdvlF+boaveZuM=",
+        "vendorHash": "sha256-9M98W1MW3DtvhPuwYePZx0cT4BFbSGlfT7Tq8+ZavZA="
+      },
+      "privacy": {
+        "hash": "sha256-XN3FQrR0jVxQ9iTudBvs/h8i9oUinsogKc0Ah3LkCXk=",
+        "npmDepsHash": "sha256-240ApxYfVPqx0XAUgolzm3UplhWu4dWMh3yh9sL3Qog=",
+        "vendorHash": "sha256-T6GexLQN44bhs9GdBjZ/ptE6VJIAGPzJS9MbuKFO65U="
+      },
+      "recommendations": {
+        "hash": "sha256-iS7ToR6onNU4X9qsKLCzLznZxkZbmJWM4qXvvWqqgto=",
+        "npmDepsHash": "sha256-8mRPVxhAYM9Zy2uEaQfj0mJ7iZ7TJ58JEDRO6S/QPmQ=",
+        "vendorHash": "sha256-fO0zcZkRH+RRtXfO8M3KWv+NN5SMwQ4Tm+QNfq+Bp3E="
+      },
+      "related_resources": {
+        "hash": "sha256-fR2zRar7XQYYGACRmscv9Yaet7GSaSo4ijp8KtJGgFo=",
+        "npmDepsHash": "sha256-4nR65y8jDtf2NaJ1tWdsYX1erBjoL5LtjlLFsrqBl9I=",
+        "vendorHash": "sha256-vSG+gy8CxpAAYO7TMsQ6+gNZpPyFaxFLVLOQygSN4Rw="
+      },
+      "serverinfo": {
+        "hash": "sha256-xPfztLibX+vTGIw57J5z3dEAb2DV08yyuStfjzQkg3Y=",
+        "vendorHash": "sha256-+Z7myk/Hd07BmNMjrp3jCB8Op8fIwySH+gkIIGVZU7U="
+      },
+      "survey_client": {
+        "hash": "sha256-wIGE+tngHGorJxCcNzDkFk5N89YelInEoKh6XEHd/sQ=",
+        "vendorHash": "sha256-aqxZhij8lNwQ9KbgxTkDhH/uHxb2nS/XwKB/J+aOwKs="
+      },
+      "suspicious_login": {
+        "hash": "sha256-wexDtm0q5hxyxtrMUvqAXahOqQLrrj8Ijvpc39Ficgc=",
+        "vendorHash": "sha256-zqmah4zk8P1zewmTPKc5IddGVmJndXOCzzM/d2du9D0="
+      },
+      "text": {
+        "hash": "sha256-+LwK9plRnKLD0yyzKEfbLiHtFfz/g3BbkKPzz3OiVU4=",
+        "npmDepsHash": "sha256-Gyl3XpIVceAWV++asM8XEY0mz8dOhdfsPAdy9cDCN80=",
+        "vendorHash": "sha256-SFU9rGRfhQ67VGSBmdv8CEtU6Gc4217OmU7fgkbhcwQ="
+      },
+      "twofactor_nextcloud_notification": {
+        "hash": "sha256-wDbX4ziuXQU29k7gC40AmUIgtK6WiB26g1FQWTbai8s=",
+        "npmDepsHash": "sha256-n/O5gBhdW92hS7QCPYdelR+LOEAse+wzjcXW7f+F2EE=",
+        "vendorHash": "sha256-HwZbHJ140YOuO2vK79S8SVCI4GQ997Wkp4aAWONU+i8="
+      },
+      "twofactor_totp": {
+        "hash": "sha256-aGC3zrVep6uESIbPb2TjLL9g/StoKn/9vKUzyNXFvDQ=",
+        "npmDepsHash": "sha256-9CjvgyGCAe2V+9DlcuNvu5RCrc/S1yr1ja/ZtSVgVOY=",
+        "vendorHash": "sha256-iFhphDVyzJTK3gH8e5hm3CRQqMTzgBR9wZ1AwIk2zXQ="
+      },
+      "viewer": {
+        "hash": "sha256-UDsFcIGgjy6fmiFo2eoo3sCJUfpgYOa5cOWufk7y0gs=",
+        "npmDepsHash": "sha256-9ESBEt/2YUmGNt+kHMXs8xAbDBIhMSqYyvKfCiq67eg=",
+        "vendorHash": "sha256-LOeGWx6pJtxrkU9BQx/eqFeHLI3S2zXuNK1LUafhv7E="
+      }
+    }
+  }
+}
