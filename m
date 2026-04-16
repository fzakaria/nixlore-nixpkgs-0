From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] authelia: move to pkgs/by-name
Date: Thu, 16 Apr 2026 22:15:38 +0000
Message-ID: <510723.patch.5f1a2f9ff3de@nixpkgs.nixlore.dev>
In-Reply-To: <510723@nixpkgs.nixlore.dev>
References: <510723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510723/commits/5f1a2f9ff3de6f30ec4345478d8e9c07593b9865
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds

(cherry picked from commit 4d83050a1f80f6fab8f741c02294cc47c4c1fbce)
---
 ci/OWNERS                            |   2 +-
 pkgs/by-name/au/authelia/package.nix | 124 +++++++++++++++++++++++++++
 pkgs/by-name/au/authelia/sources.nix |  14 +++
 pkgs/by-name/au/authelia/update.sh   |  70 +++++++++++++++
 pkgs/by-name/au/authelia/web.nix     |  59 +++++++++++++
 pkgs/servers/authelia/default.nix    | 122 --------------------------
 pkgs/servers/authelia/sources.nix    |  14 ---
 pkgs/servers/authelia/update.sh      |  70 ---------------
 pkgs/servers/authelia/web.nix        |  59 -------------
 pkgs/top-level/all-packages.nix      |   4 -
 10 files changed, 268 insertions(+), 270 deletions(-)
 create mode 100644 pkgs/by-name/au/authelia/package.nix
 create mode 100644 pkgs/by-name/au/authelia/sources.nix
 create mode 100755 pkgs/by-name/au/authelia/update.sh
 create mode 100644 pkgs/by-name/au/authelia/web.nix
 delete mode 100644 pkgs/servers/authelia/default.nix
 delete mode 100644 pkgs/servers/authelia/sources.nix
 delete mode 100755 pkgs/servers/authelia/update.sh
 delete mode 100644 pkgs/servers/authelia/web.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index d0c9e18922be..f68eaad61bed 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -498,7 +498,7 @@ pkgs/development/interpreters/elixir/   @NixOS/beam
 pkgs/development/interpreters/lfe/      @NixOS/beam
 
 # Authelia
-pkgs/servers/authelia/ @06kellyjac @dit7ya @nicomem
+pkgs/by-name/au/authelia/ @06kellyjac @dit7ya @nicomem
 
 # OctoDNS
 pkgs/by-name/oc/octodns/ @anthonyroussel
diff --git a/pkgs/by-name/au/authelia/package.nix b/pkgs/by-name/au/authelia/package.nix
new file mode 100644
index 000000000000..c4a5275c7e69
--- /dev/null
+++ b/pkgs/by-name/au/authelia/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  stdenv,
+  nodejs,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm,
+  fetchFromGitHub,
+  buildGo124Module,
+  installShellFiles,
+  callPackage,
+  nixosTests,
+  authelia-web ? callPackage ./web.nix {
+    inherit
+      nodejs
+      fetchPnpmDeps
+      pnpmConfigHook
+      pnpm
+      fetchFromGitHub
+      ;
+  },
+}:
+
+let
+  buildGoModule = buildGo124Module;
+
+  inherit (import ./sources.nix { inherit fetchFromGitHub; })
+    pname
+    version
+    src
+    vendorHash
+    ;
+
+  web = authelia-web;
+in
+buildGoModule rec {
+  inherit
+    pname
+    version
+    src
+    vendorHash
+    ;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ## FIXME: add swagger-ui https://github.com/authelia/authelia/blob/master/cmd/authelia-scripts/cmd/build.go#L148
+  postPatch = ''
+    cp -r api internal/server/public_html
+    cp -r ${web}/share/authelia-web/* internal/server/public_html
+  '';
+
+  subPackages = [ "cmd/authelia" ];
+
+  ldflags =
+    let
+      p = "github.com/authelia/authelia/v${lib.versions.major version}/internal/utils";
+    in
+    [
+      "-s"
+      "-w"
+      "-X ${p}.BuildTag=v${version}"
+      "-X '${p}.BuildState=tagged clean'"
+      "-X ${p}.BuildBranch=v${version}"
+      "-X ${p}.BuildExtra=nixpkgs"
+    ];
+
+  # It is required to set this to avoid a change in the
+  # handling of sync map in go 1.24+
+  # Upstream issue: https://github.com/authelia/authelia/issues/8980
+  env.GOEXPERIMENT = "nosynchashtriemap";
+
+  # several tests with networking and several that want chromium
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p $out/etc/authelia
+    cp config.template.yml $out/etc/authelia
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd authelia \
+      --bash <($out/bin/authelia completion bash) \
+      --fish <($out/bin/authelia completion fish) \
+      --zsh <($out/bin/authelia completion zsh)
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/authelia --help
+    $out/bin/authelia --version | grep "v${version}"
+    $out/bin/authelia build-info | grep 'v${version}\|nixpkgs'
+
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    # if overriding replace the postPatch to put your web UI output in internal/server/public_html
+    inherit web;
+    updateScript = ./update.sh;
+    tests = { inherit (nixosTests) authelia; };
+  };
+
+  meta = {
+    homepage = "https://www.authelia.com/";
+    changelog = "https://github.com/authelia/authelia/releases/tag/v${version}";
+    description = "Single Sign-On Multi-Factor portal for web apps";
+    longDescription = ''
+      Authelia is an open-source authentication and authorization server
+      providing two-factor authentication and single sign-on (SSO) for your
+      applications via a web portal. It acts as a companion for reverse proxies
+      like nginx, Traefik, caddy or HAProxy to let them know whether requests
+      should either be allowed or redirected to Authelia's portal for
+      authentication.
+    '';
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jk
+      dit7ya
+      nicomem
+    ];
+    mainProgram = "authelia";
+  };
+}
diff --git a/pkgs/by-name/au/authelia/sources.nix b/pkgs/by-name/au/authelia/sources.nix
new file mode 100644
index 000000000000..e11ab232d1cf
--- /dev/null
+++ b/pkgs/by-name/au/authelia/sources.nix
@@ -0,0 +1,14 @@
+{ fetchFromGitHub }:
+rec {
+  pname = "authelia";
+  version = "4.39.12";
+
+  src = fetchFromGitHub {
+    owner = "authelia";
+    repo = "authelia";
+    rev = "v${version}";
+    hash = "sha256-u7TIhOGXfvWdAXvpL5qa43jaoa7PNAVL2MtGEuWBDPc=";
+  };
+  vendorHash = "sha256-7RoPv4OvOhiv+TmYOJuW95h/uh2LuTrpUSAZiTvbh7g=";
+  pnpmDepsHash = "sha256-uRwSpy/aZA4hG2rEY8hlD8pXJ7lvNoIa6a3VSZuZgcs=";
+}
diff --git a/pkgs/by-name/au/authelia/update.sh b/pkgs/by-name/au/authelia/update.sh
new file mode 100755
index 000000000000..a7f56fc6c571
--- /dev/null
+++ b/pkgs/by-name/au/authelia/update.sh
@@ -0,0 +1,70 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=./. -i bash -p coreutils gnused curl nix jq nodejs
+set -euo pipefail
+
+DRV_DIR="$(dirname "${BASH_SOURCE[0]}")"
+DRV_DIR=$(realpath "$DRV_DIR")
+NIXPKGS_ROOT="$DRV_DIR/../../.."
+NIXPKGS_ROOT=$(realpath "$NIXPKGS_ROOT")
+
+instantiateClean() {
+    nix-instantiate --eval --strict -E "with import ./. {}; $1" | cut -d\" -f2
+}
+fetchNewHash() {
+    set +eo pipefail
+    HASH="$(nix-build -A "$1" 2>&1 >/dev/null | grep "got:" | cut -d':' -f2 | sed 's| ||g')"
+    set -eo pipefail
+    if [ -z "$HASH" ]; then
+      echo "Could not generate hash" >&2
+      exit 1
+    else
+      echo "$HASH"
+    fi
+}
+replace() {
+    sed -i "s@$1@$2@g" "$3"
+}
+
+# provide a github token so you don't get rate limited
+# if you use gh cli you can use:
+#     `export GITHUB_TOKEN="$(cat ~/.config/gh/config.yml | yq '.hosts."github.com".oauth_token' -r)"`
+# or just set your token by hand:
+#     `read -s -p "Enter your token: " GITHUB_TOKEN; export GITHUB_TOKEN`
+#     (we use read so it doesn't show in our shell history and in secret mode so the token you paste isn't visible)
+if [ -z "${GITHUB_TOKEN:-}" ]; then
+    echo "no GITHUB_TOKEN provided - you could meet API request limiting" >&2
+fi
+
+OLD_VERSION=$(instantiateClean "authelia.version")
+
+LATEST_TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} --silent https://api.github.com/repos/authelia/authelia/releases/latest | jq -r '.tag_name')
+NEW_VERSION=$(echo ${LATEST_TAG} | sed 's/^v//')
+
+if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
+    echo "already up to date"
+    exit
+fi
+
+TMP_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+echo "New version $NEW_VERSION"
+replace "$OLD_VERSION" "$NEW_VERSION" "$DRV_DIR/sources.nix"
+OLD_SRC_HASH="$(instantiateClean authelia.src.outputHash)"
+echo "Old src hash $OLD_SRC_HASH"
+replace "$OLD_SRC_HASH" "$TMP_HASH" "$DRV_DIR/sources.nix"
+NEW_SRC_HASH="$(fetchNewHash authelia.src)"
+echo "New src hash $NEW_SRC_HASH"
+replace "$TMP_HASH" "$NEW_SRC_HASH" "$DRV_DIR/sources.nix"
+
+OLD_PNPM_DEPS_HASH="$(instantiateClean authelia.web.pnpmDeps.outputHash)"
+echo "Old pnpm deps hash $OLD_PNPM_DEPS_HASH"
+replace "$OLD_PNPM_DEPS_HASH" "$TMP_HASH" "$DRV_DIR/sources.nix"
+NEW_PNPM_DEPS_HASH="$(fetchNewHash authelia.web)"
+echo "New pnpm deps hash $NEW_PNPM_DEPS_HASH"
+replace "$TMP_HASH" "$NEW_PNPM_DEPS_HASH" "$DRV_DIR/sources.nix"
+
+OLD_GO_VENDOR_HASH="$(instantiateClean authelia.vendorHash)"
+echo "Old go vendor hash $OLD_GO_VENDOR_HASH"
+replace "$OLD_GO_VENDOR_HASH" "$TMP_HASH" "$DRV_DIR/sources.nix"
+NEW_GO_VENDOR_HASH="$(fetchNewHash authelia.goModules)"
+echo "New go vendor hash $NEW_GO_VENDOR_HASH"
+replace "$TMP_HASH" "$NEW_GO_VENDOR_HASH" "$DRV_DIR/sources.nix"
diff --git a/pkgs/by-name/au/authelia/web.nix b/pkgs/by-name/au/authelia/web.nix
new file mode 100644
index 000000000000..9ae3faf4c9ba
--- /dev/null
+++ b/pkgs/by-name/au/authelia/web.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  nodejs,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm,
+  fetchFromGitHub,
+}:
+
+let
+  inherit (import ./sources.nix { inherit fetchFromGitHub; })
+    pname
+    version
+    src
+    pnpmDepsHash
+    ;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "${pname}-web";
+  inherit src version;
+
+  sourceRoot = "${finalAttrs.src.name}/web";
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    inherit pnpm; # This may be different than pkgs.pnpm
+    fetcherVersion = 1;
+    hash = pnpmDepsHash;
+  };
+
+  postPatch = ''
+    substituteInPlace ./vite.config.ts \
+      --replace 'outDir: "../internal/server/public_html"' 'outDir: "dist"'
+  '';
+
+  postBuild = ''
+    pnpm run build
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+    mv dist $out/share/authelia-web
+
+    runHook postInstall
+  '';
+})
diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
deleted file mode 100644
index 8674cc2b00da..000000000000
--- a/pkgs/servers/authelia/default.nix
+++ /dev/null
@@ -1,122 +0,0 @@
-{
-  lib,
-  stdenv,
-  nodejs,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  pnpm,
-  fetchFromGitHub,
-  buildGoModule,
-  installShellFiles,
-  callPackage,
-  nixosTests,
-  authelia-web ? callPackage ./web.nix {
-    inherit
-      nodejs
-      fetchPnpmDeps
-      pnpmConfigHook
-      pnpm
-      fetchFromGitHub
-      ;
-  },
-}:
-
-let
-  inherit (import ./sources.nix { inherit fetchFromGitHub; })
-    pname
-    version
-    src
-    vendorHash
-    ;
-
-  web = authelia-web;
-in
-buildGoModule rec {
-  inherit
-    pname
-    version
-    src
-    vendorHash
-    ;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  ## FIXME: add swagger-ui https://github.com/authelia/authelia/blob/master/cmd/authelia-scripts/cmd/build.go#L148
-  postPatch = ''
-    cp -r api internal/server/public_html
-    cp -r ${web}/share/authelia-web/* internal/server/public_html
-  '';
-
-  subPackages = [ "cmd/authelia" ];
-
-  ldflags =
-    let
-      p = "github.com/authelia/authelia/v${lib.versions.major version}/internal/utils";
-    in
-    [
-      "-s"
-      "-w"
-      "-X ${p}.BuildTag=v${version}"
-      "-X '${p}.BuildState=tagged clean'"
-      "-X ${p}.BuildBranch=v${version}"
-      "-X ${p}.BuildExtra=nixpkgs"
-    ];
-
-  # It is required to set this to avoid a change in the
-  # handling of sync map in go 1.24+
-  # Upstream issue: https://github.com/authelia/authelia/issues/8980
-  env.GOEXPERIMENT = "nosynchashtriemap";
-
-  # several tests with networking and several that want chromium
-  doCheck = false;
-
-  postInstall = ''
-    mkdir -p $out/etc/authelia
-    cp config.template.yml $out/etc/authelia
-  ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd authelia \
-      --bash <($out/bin/authelia completion bash) \
-      --fish <($out/bin/authelia completion fish) \
-      --zsh <($out/bin/authelia completion zsh)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/authelia --help
-    $out/bin/authelia --version | grep "v${version}"
-    $out/bin/authelia build-info | grep 'v${version}\|nixpkgs'
-
-    runHook postInstallCheck
-  '';
-
-  passthru = {
-    # if overriding replace the postPatch to put your web UI output in internal/server/public_html
-    inherit web;
-    updateScript = ./update.sh;
-    tests = { inherit (nixosTests) authelia; };
-  };
-
-  meta = {
-    homepage = "https://www.authelia.com/";
-    changelog = "https://github.com/authelia/authelia/releases/tag/v${version}";
-    description = "Single Sign-On Multi-Factor portal for web apps";
-    longDescription = ''
-      Authelia is an open-source authentication and authorization server
-      providing two-factor authentication and single sign-on (SSO) for your
-      applications via a web portal. It acts as a companion for reverse proxies
-      like nginx, Traefik, caddy or HAProxy to let them know whether requests
-      should either be allowed or redirected to Authelia's portal for
-      authentication.
-    '';
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      jk
-      dit7ya
-      nicomem
-    ];
-    mainProgram = "authelia";
-  };
-}
diff --git a/pkgs/servers/authelia/sources.nix b/pkgs/servers/authelia/sources.nix
deleted file mode 100644
index e11ab232d1cf..000000000000
--- a/pkgs/servers/authelia/sources.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ fetchFromGitHub }:
-rec {
-  pname = "authelia";
-  version = "4.39.12";
-
-  src = fetchFromGitHub {
-    owner = "authelia";
-    repo = "authelia";
-    rev = "v${version}";
-    hash = "sha256-u7TIhOGXfvWdAXvpL5qa43jaoa7PNAVL2MtGEuWBDPc=";
-  };
-  vendorHash = "sha256-7RoPv4OvOhiv+TmYOJuW95h/uh2LuTrpUSAZiTvbh7g=";
-  pnpmDepsHash = "sha256-uRwSpy/aZA4hG2rEY8hlD8pXJ7lvNoIa6a3VSZuZgcs=";
-}
diff --git a/pkgs/servers/authelia/update.sh b/pkgs/servers/authelia/update.sh
deleted file mode 100755
index a7f56fc6c571..000000000000
--- a/pkgs/servers/authelia/update.sh
+++ /dev/null
@@ -1,70 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=./. -i bash -p coreutils gnused curl nix jq nodejs
-set -euo pipefail
-
-DRV_DIR="$(dirname "${BASH_SOURCE[0]}")"
-DRV_DIR=$(realpath "$DRV_DIR")
-NIXPKGS_ROOT="$DRV_DIR/../../.."
-NIXPKGS_ROOT=$(realpath "$NIXPKGS_ROOT")
-
-instantiateClean() {
-    nix-instantiate --eval --strict -E "with import ./. {}; $1" | cut -d\" -f2
-}
-fetchNewHash() {
-    set +eo pipefail
-    HASH="$(nix-build -A "$1" 2>&1 >/dev/null | grep "got:" | cut -d':' -f2 | sed 's| ||g')"
-    set -eo pipefail
-    if [ -z "$HASH" ]; then
-      echo "Could not generate hash" >&2
-      exit 1
-    else
-      echo "$HASH"
-    fi
-}
-replace() {
-    sed -i "s@$1@$2@g" "$3"
-}
-
-# provide a github token so you don't get rate limited
-# if you use gh cli you can use:
-#     `export GITHUB_TOKEN="$(cat ~/.config/gh/config.yml | yq '.hosts."github.com".oauth_token' -r)"`
-# or just set your token by hand:
-#     `read -s -p "Enter your token: " GITHUB_TOKEN; export GITHUB_TOKEN`
-#     (we use read so it doesn't show in our shell history and in secret mode so the token you paste isn't visible)
-if [ -z "${GITHUB_TOKEN:-}" ]; then
-    echo "no GITHUB_TOKEN provided - you could meet API request limiting" >&2
-fi
-
-OLD_VERSION=$(instantiateClean "authelia.version")
-
-LATEST_TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} --silent https://api.github.com/repos/authelia/authelia/releases/latest | jq -r '.tag_name')
-NEW_VERSION=$(echo ${LATEST_TAG} | sed 's/^v//')
-
-if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
-    echo "already up to date"
-    exit
-fi
-
-TMP_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
-echo "New version $NEW_VERSION"
-replace "$OLD_VERSION" "$NEW_VERSION" "$DRV_DIR/sources.nix"
-OLD_SRC_HASH="$(instantiateClean authelia.src.outputHash)"
-echo "Old src hash $OLD_SRC_HASH"
-replace "$OLD_SRC_HASH" "$TMP_HASH" "$DRV_DIR/sources.nix"
-NEW_SRC_HASH="$(fetchNewHash authelia.src)"
-echo "New src hash $NEW_SRC_HASH"
-replace "$TMP_HASH" "$NEW_SRC_HASH" "$DRV_DIR/sources.nix"
-
-OLD_PNPM_DEPS_HASH="$(instantiateClean authelia.web.pnpmDeps.outputHash)"
-echo "Old pnpm deps hash $OLD_PNPM_DEPS_HASH"
-replace "$OLD_PNPM_DEPS_HASH" "$TMP_HASH" "$DRV_DIR/sources.nix"
-NEW_PNPM_DEPS_HASH="$(fetchNewHash authelia.web)"
-echo "New pnpm deps hash $NEW_PNPM_DEPS_HASH"
-replace "$TMP_HASH" "$NEW_PNPM_DEPS_HASH" "$DRV_DIR/sources.nix"
-
-OLD_GO_VENDOR_HASH="$(instantiateClean authelia.vendorHash)"
-echo "Old go vendor hash $OLD_GO_VENDOR_HASH"
-replace "$OLD_GO_VENDOR_HASH" "$TMP_HASH" "$DRV_DIR/sources.nix"
-NEW_GO_VENDOR_HASH="$(fetchNewHash authelia.goModules)"
-echo "New go vendor hash $NEW_GO_VENDOR_HASH"
-replace "$TMP_HASH" "$NEW_GO_VENDOR_HASH" "$DRV_DIR/sources.nix"
diff --git a/pkgs/servers/authelia/web.nix b/pkgs/servers/authelia/web.nix
deleted file mode 100644
index 9ae3faf4c9ba..000000000000
--- a/pkgs/servers/authelia/web.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  stdenv,
-  nodejs,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  pnpm,
-  fetchFromGitHub,
-}:
-
-let
-  inherit (import ./sources.nix { inherit fetchFromGitHub; })
-    pname
-    version
-    src
-    pnpmDepsHash
-    ;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "${pname}-web";
-  inherit src version;
-
-  sourceRoot = "${finalAttrs.src.name}/web";
-
-  nativeBuildInputs = [
-    nodejs
-    pnpmConfigHook
-    pnpm
-  ];
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      sourceRoot
-      ;
-    inherit pnpm; # This may be different than pkgs.pnpm
-    fetcherVersion = 1;
-    hash = pnpmDepsHash;
-  };
-
-  postPatch = ''
-    substituteInPlace ./vite.config.ts \
-      --replace 'outDir: "../internal/server/public_html"' 'outDir: "dist"'
-  '';
-
-  postBuild = ''
-    pnpm run build
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share
-    mv dist $out/share/authelia-web
-
-    runHook postInstall
-  '';
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5ba924167ae..0709840b248b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1507,10 +1507,6 @@ with pkgs;
 
   asymptote = libsForQt5.callPackage ../tools/graphics/asymptote { };
 
-  authelia = callPackage ../servers/authelia {
-    buildGoModule = buildGo124Module;
-  };
-
   authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
 
   autoflake = with python3.pkgs; toPythonApplication autoflake;
