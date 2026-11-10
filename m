From: "Patrick Hobusch" <patrick@hobusch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elasticsearch8: init at 8.19.24
Date: Tue, 10 Nov 2026 14:24:02 +0000
Message-ID: <586141.patch.49fc61188564@nixpkgs.nixlore.dev>
In-Reply-To: <586141@nixpkgs.nixlore.dev>
References: <586141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586141/commits/49fc61188564debd4775d0b251aea5ae830565e4
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elasticsearch 7 is EOL, and Elastic requires existing 7.17 clusters to
upgrade to 8.19 before moving on to 9.x, so 8.x is needed as a step on
the upgrade path.

The JDK is pinned to 25: with JDK 21, which still uses the COMPAT locale
provider, the entitlements checks introduced in 8.18 abort startup when
no file-based log4j appenders initialise the calendar data first, as
with the NixOS module's default logging configuration.

x86_64-darwin is not supported as Elastic no longer publishes it.

Assisted-by: Claude Code:claude-opus-5-5
---
 nixos/tests/elk.nix                          |   6 ++
 pkgs/by-name/el/elasticsearch8/es-home.patch |  22 ++++
 pkgs/by-name/el/elasticsearch8/package.nix   | 102 +++++++++++++++++++
 pkgs/by-name/el/elasticsearch8/update.sh     |  47 +++++++++
 4 files changed, 177 insertions(+)
 create mode 100644 pkgs/by-name/el/elasticsearch8/es-home.patch
 create mode 100644 pkgs/by-name/el/elasticsearch8/package.nix
 create mode 100755 pkgs/by-name/el/elasticsearch8/update.sh

diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index d10eb1192c89..c46a1f8a7d7c 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -294,5 +294,11 @@ in
       filebeat = pkgs.filebeat7;
       metricbeat = pkgs.metricbeat7;
     };
+    ELK-8 = mkElkTest "elk-8" {
+      elasticsearch = pkgs.elasticsearch8;
+      logstash = pkgs.logstash7;
+      filebeat = pkgs.filebeat7;
+      metricbeat = pkgs.metricbeat7;
+    };
   };
 }
diff --git a/pkgs/by-name/el/elasticsearch8/es-home.patch b/pkgs/by-name/el/elasticsearch8/es-home.patch
new file mode 100644
index 000000000000..03f74058397e
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch8/es-home.patch
@@ -0,0 +1,22 @@
+--- a/bin/elasticsearch-env
++++ b/bin/elasticsearch-env
+@@ -19,6 +19,7 @@
+   fi
+ done
+ 
++if [ -z "$ES_HOME" ]; then
+ # determine Elasticsearch home; to do this, we strip from the path until we find
+ # bin, and then strip bin (there is an assumption here that there is no nested
+ # directory under bin also named bin)
+@@ -31,6 +32,11 @@
+   ES_HOME=`dirname "$ES_HOME"`
+ done
+ ES_HOME=`dirname "$ES_HOME"`
++fi
++
++if [ -z "$ES_JAVA_HOME" ]; then
++  ES_JAVA_HOME=@jdk@
++fi
+ 
+ # now set the path to java
+ if [ ! -z "$ES_JAVA_HOME" ]; then
diff --git a/pkgs/by-name/el/elasticsearch8/package.nix b/pkgs/by-name/el/elasticsearch8/package.nix
new file mode 100644
index 000000000000..1d91e6cf67c3
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch8/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  replaceVars,
+  makeWrapper,
+  autoPatchelfHook,
+  bash,
+  coreutils,
+  jdk25_headless,
+  zlib,
+  testers,
+  nixosTests,
+}:
+
+let
+  jdk = jdk25_headless;
+
+  platforms = {
+    x86_64-linux = {
+      name = "linux-x86_64";
+      hash = "sha512-7sJ1ELGKP2WOvm4TkK+SJnGFxteY4KXBgmpTGL5n9ctjjpg8E0OUom2D7o0hWK8f7vD4MFv4+oycKKcAX7DaDA==";
+    };
+    aarch64-linux = {
+      name = "linux-aarch64";
+      hash = "sha512-s0mw5l9s3GFrjD6+R9FBNLjT3Oh7dsmztwHbIlMWm7batNT/qHwxFJid/jA0IeKgy5ES16t08aUQVBtI76h1mA==";
+    };
+    aarch64-darwin = {
+      name = "darwin-aarch64";
+      hash = "sha512-7OOUxCG1/wkdu2ffsWOSl4y2pk+sDVfHK6mK+Cmh0iKk4/FhC6rr1agc7m/cLbDgVNqvlQaG0XdnBS72S4aQ2Q==";
+    };
+  };
+
+  platform =
+    platforms.${stdenv.hostPlatform.system}
+      or (throw "elasticsearch8: unsupported system ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "elasticsearch";
+  version = "8.19.24";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://artifacts.elastic.co/downloads/elasticsearch/elasticsearch-${finalAttrs.version}-${platform.name}.tar.gz";
+    inherit (platform) hash;
+  };
+
+  patches = [
+    (replaceVars ./es-home.patch { inherit jdk; })
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
+
+  buildInputs = [
+    bash
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -R bin config lib modules plugins $out
+
+    # Only wrap the server launcher: the other CLI tools derive their name from $0
+    wrapProgram $out/bin/elasticsearch \
+      --prefix PATH : ${lib.makeBinPath [ coreutils ]}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit jdk;
+    enableUnfree = true;
+    updateScript = ./update.sh;
+    tests = {
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
+      inherit (nixosTests.elk.unfree) ELK-8;
+    };
+  };
+
+  meta = {
+    description = "Open Source, Distributed, RESTful Search Engine";
+    homepage = "https://www.elastic.co/elasticsearch";
+    changelog = "https://github.com/elastic/elasticsearch/releases/tag/v${finalAttrs.version}";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    license = lib.licenses.elastic20;
+    platforms = lib.attrNames platforms;
+    maintainers = with lib.maintainers; [
+      basvandijk
+    ];
+    mainProgram = "elasticsearch";
+  };
+})
diff --git a/pkgs/by-name/el/elasticsearch8/update.sh b/pkgs/by-name/el/elasticsearch8/update.sh
new file mode 100755
index 000000000000..fcae8e839880
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch8/update.sh
@@ -0,0 +1,47 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils curl gnused jq xxd
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+nixpkgs=$(git rev-parse --show-toplevel)
+pkgFile=package.nix
+pluginsFile=$nixpkgs/pkgs/servers/search/elasticsearch/plugins.nix
+
+oldVersion=$(sed -n 's/^  version = "\(.*\)";$/\1/p' "$pkgFile")
+newVersion=$(curl -sfL ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} \
+  "https://api.github.com/repos/elastic/elasticsearch/releases?per_page=100" |
+  jq -r '.[] | select(.prerelease | not) | .tag_name | ltrimstr("v") | select(startswith("8."))' |
+  sort -V | tail -n1)
+
+if [[ "$oldVersion" == "$newVersion" ]]; then
+  echo "elasticsearch8 is up to date: $oldVersion"
+  exit 0
+fi
+
+sri() {
+  curl -sfL "$1.sha512" | cut -d' ' -f1 | xxd -r -p | base64 -w0 | sed 's/^/sha512-/'
+}
+
+replaceHash() {
+  local file=$1 oldUrl=$2 newUrl=$3 old new
+  old=$(sri "$oldUrl")
+  new=$(sri "$newUrl")
+  sed -i "s|$old|$new|" "$file"
+}
+
+base=https://artifacts.elastic.co/downloads/elasticsearch
+for platform in linux-x86_64 linux-aarch64 darwin-aarch64; do
+  replaceHash "$pkgFile" \
+    "$base/elasticsearch-$oldVersion-$platform.tar.gz" \
+    "$base/elasticsearch-$newVersion-$platform.tar.gz"
+done
+
+pluginBase=https://artifacts.elastic.co/downloads/elasticsearch-plugins
+for plugin in analysis-icu analysis-kuromoji analysis-phonetic analysis-smartcn discovery-ec2; do
+  replaceHash "$pluginsFile" \
+    "$pluginBase/$plugin/$plugin-$oldVersion.zip" \
+    "$pluginBase/$plugin/$plugin-$newVersion.zip"
+done
+
+sed -i "s|\"$oldVersion\"|\"$newVersion\"|" "$pkgFile" "$pluginsFile"
