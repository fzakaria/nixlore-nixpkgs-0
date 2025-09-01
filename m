From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mailpit: move to pkgs/by-name
Date: Mon, 01 Sep 2025 14:27:27 +0000
Message-ID: <439213.patch.a1fffa47ebad@nixpkgs.nixlore.dev>
In-Reply-To: <439213@nixpkgs.nixlore.dev>
References: <439213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439213/commits/a1fffa47ebad2e7a0c46366fb6097c4b6170d709
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailpit/package.nix   | 101 ++++++++++++++++++++++++++
 pkgs/by-name/ma/mailpit/source.nix    |   6 ++
 pkgs/by-name/ma/mailpit/update.sh     |  73 +++++++++++++++++++
 pkgs/servers/mail/mailpit/default.nix |  98 -------------------------
 pkgs/servers/mail/mailpit/source.nix  |   6 --
 pkgs/servers/mail/mailpit/update.sh   |  73 -------------------
 pkgs/top-level/all-packages.nix       |   3 -
 7 files changed, 180 insertions(+), 180 deletions(-)
 create mode 100644 pkgs/by-name/ma/mailpit/package.nix
 create mode 100644 pkgs/by-name/ma/mailpit/source.nix
 create mode 100755 pkgs/by-name/ma/mailpit/update.sh
 delete mode 100644 pkgs/servers/mail/mailpit/default.nix
 delete mode 100644 pkgs/servers/mail/mailpit/source.nix
 delete mode 100755 pkgs/servers/mail/mailpit/update.sh

diff --git a/pkgs/by-name/ma/mailpit/package.nix b/pkgs/by-name/ma/mailpit/package.nix
new file mode 100644
index 000000000000..90559dfa6957
--- /dev/null
+++ b/pkgs/by-name/ma/mailpit/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  nodejs,
+  python3,
+  libtool,
+  cctools,
+  npmHooks,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  testers,
+  mailpit,
+  nixosTests,
+}:
+
+let
+  source = import ./source.nix;
+
+  inherit (source)
+    version
+    vendorHash
+    ;
+
+  src = fetchFromGitHub {
+    owner = "axllent";
+    repo = "mailpit";
+    rev = "v${version}";
+    hash = source.hash;
+  };
+
+  libtool' = if stdenv.hostPlatform.isDarwin then cctools else libtool;
+
+  # Separate derivation, because if we mix this in buildGoModule, the separate
+  # go-modules build inherits specific attributes and fails. Getting that to
+  # work is hackier than just splitting the build.
+  ui = stdenv.mkDerivation {
+    pname = "mailpit-ui";
+    inherit src version;
+
+    npmDeps = fetchNpmDeps {
+      inherit src;
+      hash = source.npmDepsHash;
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      python3
+      libtool'
+      npmHooks.npmConfigHook
+    ];
+
+    buildPhase = ''
+      npm run package
+    '';
+
+    installPhase = ''
+      mv server/ui/dist $out
+    '';
+  };
+
+in
+
+buildGoModule {
+  pname = "mailpit";
+  inherit src version vendorHash;
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/axllent/mailpit/config.Version=${version}"
+  ];
+
+  preBuild = ''
+    cp -r ${ui} server/ui/dist
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) mailpit;
+    version = testers.testVersion {
+      package = mailpit;
+      command = "mailpit version --no-release-check";
+    };
+  };
+
+  passthru.updateScript = {
+    supportedFeatures = [ "commit" ];
+    command = ./update.sh;
+  };
+
+  meta = with lib; {
+    description = "Email and SMTP testing tool with API for developers";
+    homepage = "https://github.com/axllent/mailpit";
+    changelog = "https://github.com/axllent/mailpit/releases/tag/v${version}";
+    maintainers = with maintainers; [ stephank ];
+    license = licenses.mit;
+    mainProgram = "mailpit";
+  };
+}
diff --git a/pkgs/by-name/ma/mailpit/source.nix b/pkgs/by-name/ma/mailpit/source.nix
new file mode 100644
index 000000000000..ead74889f8a1
--- /dev/null
+++ b/pkgs/by-name/ma/mailpit/source.nix
@@ -0,0 +1,6 @@
+{
+  version = "1.27.7";
+  hash = "sha256-VMfts0tfvW2IeEwSXSjlYLe9vQbZdZ9MrLIa9QUJYr4=";
+  npmDepsHash = "sha256-XRg3dnB3M0KwXV4qP//z11434WsLAxSGjqAb92bHawk=";
+  vendorHash = "sha256-tMxhHxc3SmxKo358W3Fr15RPaE3iJ1ETQRWpN0AVmE4=";
+}
diff --git a/pkgs/by-name/ma/mailpit/update.sh b/pkgs/by-name/ma/mailpit/update.sh
new file mode 100755
index 000000000000..f54862d3fdc8
--- /dev/null
+++ b/pkgs/by-name/ma/mailpit/update.sh
@@ -0,0 +1,73 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix coreutils curl jq nix-prefetch-git prefetch-npm-deps
+
+set -euo pipefail
+
+OWNER=axllent
+REPO=mailpit
+
+TARGET_TAG="$(curl -L -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} "https://api.github.com/repos/$OWNER/$REPO/releases/latest" | jq -r '.tag_name')"
+TARGET_VERSION="$(echo "$TARGET_TAG" | sed -e 's/^v//')"
+
+if [[ "$UPDATE_NIX_OLD_VERSION" == "$TARGET_VERSION" ]]; then
+    # mailpit is up-to-date
+    if [[ -n "$UPDATE_NIX_ATTR_PATH" ]]; then
+        echo "[{}]";
+    fi
+
+    exit 0
+fi
+
+extractVendorHash() {
+    original="${1?original hash missing}"
+    result="$(nix-build -A mailpit.goModules 2>&1 | tail -n3 | grep 'got:' | cut -d: -f2- | xargs echo || true)"
+    [ -z "$result" ] && { echo "$original"; } || { echo "$result"; }
+}
+
+TMP="$(mktemp -d)"
+trap 'rm -rf "$TMP"' exit
+
+NIXPKGS_MAILPIT_PATH=$(cd $(dirname ${BASH_SOURCE[0]}); pwd -P)/
+SOURCE_NIX="$NIXPKGS_MAILPIT_PATH/source.nix"
+
+PREFETCH_JSON=$TMP/prefetch.json
+nix-prefetch-git --rev "$TARGET_TAG" --url "https://github.com/$OWNER/$REPO" > "$PREFETCH_JSON"
+PREFETCH_HASH="$(jq '.hash' -r < "$PREFETCH_JSON")"
+PREFETCH_PATH="$(jq '.path' -r < "$PREFETCH_JSON")"
+NPM_DEPS_HASH="$(prefetch-npm-deps $PREFETCH_PATH/package-lock.json)"
+
+FAKE_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+
+cat > $SOURCE_NIX <<-EOF
+{
+  version = "$TARGET_VERSION";
+  hash = "$PREFETCH_HASH";
+  npmDepsHash = "$NPM_DEPS_HASH";
+  vendorHash = "$FAKE_HASH";
+}
+EOF
+
+GO_HASH="$(nix-instantiate --eval -A mailpit.vendorHash | tr -d '"')"
+VENDOR_HASH=$(extractVendorHash "$GO_HASH")
+
+cat > $SOURCE_NIX <<-EOF
+{
+  version = "$TARGET_VERSION";
+  hash = "$PREFETCH_HASH";
+  npmDepsHash = "$NPM_DEPS_HASH";
+  vendorHash = "$VENDOR_HASH";
+}
+EOF
+
+if [[ -z "$UPDATE_NIX_ATTR_PATH" ]]; then
+    exit 0
+fi
+
+cat <<-EOF
+[{
+  "attrPath": "$UPDATE_NIX_ATTR_PATH",
+  "oldVersion": "$UPDATE_NIX_OLD_VERSION",
+  "newVersion": "$TARGET_VERSION",
+  "files": ["$SOURCE_NIX"]
+}]
+EOF
diff --git a/pkgs/servers/mail/mailpit/default.nix b/pkgs/servers/mail/mailpit/default.nix
deleted file mode 100644
index f0a4123977a6..000000000000
--- a/pkgs/servers/mail/mailpit/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  nodejs,
-  python3,
-  libtool,
-  npmHooks,
-  fetchFromGitHub,
-  fetchNpmDeps,
-  testers,
-  mailpit,
-  nixosTests,
-}:
-
-let
-  source = import ./source.nix;
-
-  inherit (source)
-    version
-    vendorHash
-    ;
-
-  src = fetchFromGitHub {
-    owner = "axllent";
-    repo = "mailpit";
-    rev = "v${version}";
-    hash = source.hash;
-  };
-
-  # Separate derivation, because if we mix this in buildGoModule, the separate
-  # go-modules build inherits specific attributes and fails. Getting that to
-  # work is hackier than just splitting the build.
-  ui = stdenv.mkDerivation {
-    pname = "mailpit-ui";
-    inherit src version;
-
-    npmDeps = fetchNpmDeps {
-      inherit src;
-      hash = source.npmDepsHash;
-    };
-
-    nativeBuildInputs = [
-      nodejs
-      python3
-      libtool
-      npmHooks.npmConfigHook
-    ];
-
-    buildPhase = ''
-      npm run package
-    '';
-
-    installPhase = ''
-      mv server/ui/dist $out
-    '';
-  };
-
-in
-
-buildGoModule {
-  pname = "mailpit";
-  inherit src version vendorHash;
-
-  env.CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/axllent/mailpit/config.Version=${version}"
-  ];
-
-  preBuild = ''
-    cp -r ${ui} server/ui/dist
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) mailpit;
-    version = testers.testVersion {
-      package = mailpit;
-      command = "mailpit version --no-release-check";
-    };
-  };
-
-  passthru.updateScript = {
-    supportedFeatures = [ "commit" ];
-    command = ./update.sh;
-  };
-
-  meta = with lib; {
-    description = "Email and SMTP testing tool with API for developers";
-    homepage = "https://github.com/axllent/mailpit";
-    changelog = "https://github.com/axllent/mailpit/releases/tag/v${version}";
-    maintainers = with maintainers; [ stephank ];
-    license = licenses.mit;
-    mainProgram = "mailpit";
-  };
-}
diff --git a/pkgs/servers/mail/mailpit/source.nix b/pkgs/servers/mail/mailpit/source.nix
deleted file mode 100644
index ead74889f8a1..000000000000
--- a/pkgs/servers/mail/mailpit/source.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  version = "1.27.7";
-  hash = "sha256-VMfts0tfvW2IeEwSXSjlYLe9vQbZdZ9MrLIa9QUJYr4=";
-  npmDepsHash = "sha256-XRg3dnB3M0KwXV4qP//z11434WsLAxSGjqAb92bHawk=";
-  vendorHash = "sha256-tMxhHxc3SmxKo358W3Fr15RPaE3iJ1ETQRWpN0AVmE4=";
-}
diff --git a/pkgs/servers/mail/mailpit/update.sh b/pkgs/servers/mail/mailpit/update.sh
deleted file mode 100755
index f54862d3fdc8..000000000000
--- a/pkgs/servers/mail/mailpit/update.sh
+++ /dev/null
@@ -1,73 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix coreutils curl jq nix-prefetch-git prefetch-npm-deps
-
-set -euo pipefail
-
-OWNER=axllent
-REPO=mailpit
-
-TARGET_TAG="$(curl -L -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} "https://api.github.com/repos/$OWNER/$REPO/releases/latest" | jq -r '.tag_name')"
-TARGET_VERSION="$(echo "$TARGET_TAG" | sed -e 's/^v//')"
-
-if [[ "$UPDATE_NIX_OLD_VERSION" == "$TARGET_VERSION" ]]; then
-    # mailpit is up-to-date
-    if [[ -n "$UPDATE_NIX_ATTR_PATH" ]]; then
-        echo "[{}]";
-    fi
-
-    exit 0
-fi
-
-extractVendorHash() {
-    original="${1?original hash missing}"
-    result="$(nix-build -A mailpit.goModules 2>&1 | tail -n3 | grep 'got:' | cut -d: -f2- | xargs echo || true)"
-    [ -z "$result" ] && { echo "$original"; } || { echo "$result"; }
-}
-
-TMP="$(mktemp -d)"
-trap 'rm -rf "$TMP"' exit
-
-NIXPKGS_MAILPIT_PATH=$(cd $(dirname ${BASH_SOURCE[0]}); pwd -P)/
-SOURCE_NIX="$NIXPKGS_MAILPIT_PATH/source.nix"
-
-PREFETCH_JSON=$TMP/prefetch.json
-nix-prefetch-git --rev "$TARGET_TAG" --url "https://github.com/$OWNER/$REPO" > "$PREFETCH_JSON"
-PREFETCH_HASH="$(jq '.hash' -r < "$PREFETCH_JSON")"
-PREFETCH_PATH="$(jq '.path' -r < "$PREFETCH_JSON")"
-NPM_DEPS_HASH="$(prefetch-npm-deps $PREFETCH_PATH/package-lock.json)"
-
-FAKE_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-
-cat > $SOURCE_NIX <<-EOF
-{
-  version = "$TARGET_VERSION";
-  hash = "$PREFETCH_HASH";
-  npmDepsHash = "$NPM_DEPS_HASH";
-  vendorHash = "$FAKE_HASH";
-}
-EOF
-
-GO_HASH="$(nix-instantiate --eval -A mailpit.vendorHash | tr -d '"')"
-VENDOR_HASH=$(extractVendorHash "$GO_HASH")
-
-cat > $SOURCE_NIX <<-EOF
-{
-  version = "$TARGET_VERSION";
-  hash = "$PREFETCH_HASH";
-  npmDepsHash = "$NPM_DEPS_HASH";
-  vendorHash = "$VENDOR_HASH";
-}
-EOF
-
-if [[ -z "$UPDATE_NIX_ATTR_PATH" ]]; then
-    exit 0
-fi
-
-cat <<-EOF
-[{
-  "attrPath": "$UPDATE_NIX_ATTR_PATH",
-  "oldVersion": "$UPDATE_NIX_OLD_VERSION",
-  "newVersion": "$TARGET_VERSION",
-  "files": ["$SOURCE_NIX"]
-}]
-EOF
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14b2e04db764..71847f21ff66 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3580,9 +3580,6 @@ with pkgs;
     };
   };
   mailnagWithPlugins = mailnag.withPlugins (builtins.attrValues mailnag.availablePlugins);
-  mailpit = callPackage ../servers/mail/mailpit {
-    libtool = if stdenv.hostPlatform.isDarwin then cctools else libtool;
-  };
 
   man = man-db;
 
