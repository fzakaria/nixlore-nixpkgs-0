From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] lemmy-{server,ui}: move to pkgs/by-name
Date: Sat, 07 Nov 2026 17:48:39 +0000
Message-ID: <584605.patch.9815341bed41@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/9815341bed41724e859816dc8b7adbf042b699b8
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drop update.py, nix-update works for both

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit bcb7c1b960ca61bddeff58542ad02ef5b0e4be00)
---
 pkgs/by-name/le/lemmy-server/package.nix |  92 ++++++++++++++
 pkgs/by-name/le/lemmy-ui/package.nix     |  92 ++++++++++++++
 pkgs/servers/web-apps/lemmy/pin.json     |   8 --
 pkgs/servers/web-apps/lemmy/server.nix   |  94 --------------
 pkgs/servers/web-apps/lemmy/ui.nix       |  95 --------------
 pkgs/servers/web-apps/lemmy/update.py    | 155 -----------------------
 pkgs/top-level/all-packages.nix          |   4 -
 7 files changed, 184 insertions(+), 356 deletions(-)
 create mode 100644 pkgs/by-name/le/lemmy-server/package.nix
 create mode 100644 pkgs/by-name/le/lemmy-ui/package.nix
 delete mode 100644 pkgs/servers/web-apps/lemmy/pin.json
 delete mode 100644 pkgs/servers/web-apps/lemmy/server.nix
 delete mode 100644 pkgs/servers/web-apps/lemmy/ui.nix
 delete mode 100755 pkgs/servers/web-apps/lemmy/update.py

diff --git a/pkgs/by-name/le/lemmy-server/package.nix b/pkgs/by-name/le/lemmy-server/package.nix
new file mode 100644
index 000000000000..27361c48b03a
--- /dev/null
+++ b/pkgs/by-name/le/lemmy-server/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  libpq,
+  libiconv,
+  protobuf,
+  rustfmt,
+  nixosTests,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lemmy-server";
+  version = "0.19.21";
+
+  src = fetchFromGitHub {
+    owner = "LemmyNet";
+    repo = "lemmy";
+    tag = finalAttrs.version;
+    hash = "sha256-8PB3/XoDqzaptwwzqZSZjPYIcEHoasXsKPn1wwIUsEw=";
+    fetchSubmodules = true;
+  };
+
+  preConfigure = ''
+    echo 'pub const VERSION: &str = "${finalAttrs.version}";' > crates/utils/src/version.rs
+  '';
+
+  cargoHash = "sha256-GjuP5ci1f6xGGrDkS8KyfP15Owj42YNITfK3T4MuHp0=";
+
+  buildInputs = [
+    libpq
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  env = {
+    # Using OPENSSL_NO_VENDOR is not an option on darwin
+    # As of version 0.10.35 rust-openssl looks for openssl on darwin
+    # with a hardcoded path to /usr/lib/libssl.x.x.x.dylib
+    # https://github.com/sfackler/rust-openssl/blob/master/openssl-sys/build/find_normal.rs#L115
+    OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
+    OPENSSL_INCLUDE_DIR = "${openssl.dev}/include";
+
+    PROTOC = "${protobuf}/bin/protoc";
+    PROTOC_INCLUDE = "${protobuf}/include";
+
+    # #[deny(warnings)] trips on newer rustc
+    RUSTFLAGS = "--cap-lints warn";
+  };
+  nativeBuildInputs = [
+    protobuf
+    rustfmt
+  ];
+
+  checkFlags = [
+    # test requires database access
+    "--skip=session_middleware::tests::test_session_auth"
+
+    # tests require network access
+    "--skip=scheduled_tasks::tests::test_nodeinfo_mastodon"
+    "--skip=scheduled_tasks::tests::test_nodeinfo_lemmy_ml"
+  ];
+
+  # This gets installed automatically by cargoInstallHook,
+  # but we don't actually need it, and it leaks a reference to rustc.
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    rm $out/lib/libhtml2md.so
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.lemmy-server = nixosTests.lemmy;
+  };
+
+  meta = {
+    description = "Federated link aggregator and forum";
+    homepage = "https://join-lemmy.org/";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      happysalada
+      billewanick
+      georgyo
+      lucasew
+    ];
+    teams = [ lib.teams.ngi ];
+    mainProgram = "lemmy_server";
+  };
+})
diff --git a/pkgs/by-name/le/lemmy-ui/package.nix b/pkgs/by-name/le/lemmy-ui/package.nix
new file mode 100644
index 000000000000..9c0abee7a9c2
--- /dev/null
+++ b/pkgs/by-name/le/lemmy-ui/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenvNoCC,
+  libsass,
+  vips,
+  nodejs,
+  pnpm_11,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  fetchFromGitHub,
+  nixosTests,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "lemmy-ui";
+  version = "0.19.21";
+
+  src = fetchFromGitHub {
+    owner = "LemmyNet";
+    repo = "lemmy-ui";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-2M5noLwLo6x44dfrwLkz+X3BUpSiWoXmoahGGT94yak=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm_11
+  ];
+
+  buildInputs = [
+    libsass
+    vips
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-hCyA8hKamPKfxJ8nq7wj+teoihhsijBnLGY6KI5DCbg=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run prebuild:prod
+    # Required to pass a custom value for COMMIT_HASH, as the normal
+    # `pnpm build:prod` tries to derive its value by running `git`.
+    # This value is only injected into the templated asset URLs for cache invalidation,
+    # so we don't really need a commit hash here, just a value that changes on every
+    # update.
+    pnpm exec webpack --env COMMIT_HASH="${finalAttrs.version}" --mode=production
+
+    runHook postBuild
+  '';
+
+  preInstall = ''
+    mkdir $out
+    cp -R ./dist $out
+    cp -R ./node_modules $out
+  '';
+
+  preFixup = ''
+    find $out -name libvips-cpp.so.42 -print0 | while read -d $'\0' libvips; do
+      echo replacing libvips at $libvips
+      rm $libvips
+      ln -s ${lib.getLib vips}/lib/libvips-cpp.so.42 $libvips
+    done
+  '';
+
+  passthru = {
+    inherit (finalAttrs) pnpmDeps;
+    updateScript = nix-update-script { };
+    tests.lemmy-ui = nixosTests.lemmy;
+  };
+
+  meta = {
+    description = "Web frontend for a federated link aggregator";
+    homepage = "https://join-lemmy.org/";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      happysalada
+      billewanick
+      georgyo
+      lucasew
+    ];
+    teams = [ lib.teams.ngi ];
+    inherit (nodejs.meta) platforms;
+  };
+})
diff --git a/pkgs/servers/web-apps/lemmy/pin.json b/pkgs/servers/web-apps/lemmy/pin.json
deleted file mode 100644
index c085c8334683..000000000000
--- a/pkgs/servers/web-apps/lemmy/pin.json
+++ /dev/null
@@ -1,8 +0,0 @@
-{
-  "serverVersion": "0.19.21",
-  "uiVersion": "0.19.21",
-  "serverHash": "sha256-8PB3/XoDqzaptwwzqZSZjPYIcEHoasXsKPn1wwIUsEw=",
-  "serverCargoHash": "sha256-GjuP5ci1f6xGGrDkS8KyfP15Owj42YNITfK3T4MuHp0=",
-  "uiHash": "sha256-2M5noLwLo6x44dfrwLkz+X3BUpSiWoXmoahGGT94yak=",
-  "uiPNPMDepsHash": "sha256-hCyA8hKamPKfxJ8nq7wj+teoihhsijBnLGY6KI5DCbg="
-}
diff --git a/pkgs/servers/web-apps/lemmy/server.nix b/pkgs/servers/web-apps/lemmy/server.nix
deleted file mode 100644
index 465881546cf6..000000000000
--- a/pkgs/servers/web-apps/lemmy/server.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  openssl,
-  libpq,
-  libiconv,
-  protobuf,
-  rustfmt,
-  nixosTests,
-}:
-let
-  pinData = lib.importJSON ./pin.json;
-  version = pinData.serverVersion;
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  inherit version;
-  pname = "lemmy-server";
-
-  src = fetchFromGitHub {
-    owner = "LemmyNet";
-    repo = "lemmy";
-    tag = finalAttrs.version;
-    hash = pinData.serverHash;
-    fetchSubmodules = true;
-  };
-
-  preConfigure = ''
-    echo 'pub const VERSION: &str = "${finalAttrs.version}";' > crates/utils/src/version.rs
-  '';
-
-  cargoHash = pinData.serverCargoHash;
-
-  buildInputs = [
-    libpq
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ];
-
-  env = {
-    # Using OPENSSL_NO_VENDOR is not an option on darwin
-    # As of version 0.10.35 rust-openssl looks for openssl on darwin
-    # with a hardcoded path to /usr/lib/libssl.x.x.x.dylib
-    # https://github.com/sfackler/rust-openssl/blob/master/openssl-sys/build/find_normal.rs#L115
-    OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
-    OPENSSL_INCLUDE_DIR = "${openssl.dev}/include";
-
-    PROTOC = "${protobuf}/bin/protoc";
-    PROTOC_INCLUDE = "${protobuf}/include";
-
-    # #[deny(warnings)] trips on newer rustc
-    RUSTFLAGS = "--cap-lints warn";
-  };
-  nativeBuildInputs = [
-    protobuf
-    rustfmt
-  ];
-
-  checkFlags = [
-    # test requires database access
-    "--skip=session_middleware::tests::test_session_auth"
-
-    # tests require network access
-    "--skip=scheduled_tasks::tests::test_nodeinfo_mastodon"
-    "--skip=scheduled_tasks::tests::test_nodeinfo_lemmy_ml"
-  ];
-
-  # This gets installed automatically by cargoInstallHook,
-  # but we don't actually need it, and it leaks a reference to rustc.
-  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    rm $out/lib/libhtml2md.so
-  '';
-
-  passthru = {
-    updateScript = ./update.py;
-    tests.lemmy-server = nixosTests.lemmy;
-  };
-
-  meta = {
-    description = "Federated link aggregator and forum";
-    homepage = "https://join-lemmy.org/";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [
-      happysalada
-      billewanick
-      georgyo
-      lucasew
-    ];
-    teams = [ lib.teams.ngi ];
-    mainProgram = "lemmy_server";
-  };
-})
diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
deleted file mode 100644
index d0ef5b80d54c..000000000000
--- a/pkgs/servers/web-apps/lemmy/ui.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  libsass,
-  nodejs,
-  pnpm_11,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  fetchFromGitHub,
-  nixosTests,
-  vips,
-}:
-
-let
-  pinData = lib.importJSON ./pin.json;
-in
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-
-  pname = "lemmy-ui";
-  version = pinData.uiVersion;
-
-  src = fetchFromGitHub {
-    owner = "LemmyNet";
-    repo = "lemmy-ui";
-    tag = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = pinData.uiHash;
-  };
-
-  nativeBuildInputs = [
-    nodejs
-    pnpmConfigHook
-    pnpm_11
-  ];
-
-  buildInputs = [
-    libsass
-    vips
-  ];
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = pinData.uiPNPMDepsHash;
-  };
-
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm run prebuild:prod
-    # Required to pass a custom value for COMMIT_HASH, as the normal
-    # `pnpm build:prod` tries to derive its value by running `git`.
-    # This value is only injected into the templated asset URLs for cache invalidation,
-    # so we don't really need a commit hash here, just a value that changes on every
-    # update.
-    pnpm exec webpack --env COMMIT_HASH="${finalAttrs.version}" --mode=production
-
-    runHook postBuild
-  '';
-
-  preInstall = ''
-    mkdir $out
-    cp -R ./dist $out
-    cp -R ./node_modules $out
-  '';
-
-  preFixup = ''
-    find $out -name libvips-cpp.so.42 -print0 | while read -d $'\0' libvips; do
-      echo replacing libvips at $libvips
-      rm $libvips
-      ln -s ${lib.getLib vips}/lib/libvips-cpp.so.42 $libvips
-    done
-  '';
-
-  passthru = {
-    updateScript = ./update.py;
-    tests.lemmy-ui = nixosTests.lemmy;
-  };
-
-  meta = {
-    description = "Web frontend for a federated link aggregator";
-    homepage = "https://join-lemmy.org/";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [
-      happysalada
-      billewanick
-      georgyo
-      lucasew
-    ];
-    teams = [ lib.teams.ngi ];
-    inherit (nodejs.meta) platforms;
-  };
-})
diff --git a/pkgs/servers/web-apps/lemmy/update.py b/pkgs/servers/web-apps/lemmy/update.py
deleted file mode 100755
index c9ce4e6e8823..000000000000
--- a/pkgs/servers/web-apps/lemmy/update.py
+++ /dev/null
@@ -1,155 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 python3.pkgs.semver nix-prefetch-github
-from urllib.request import Request, urlopen
-import dataclasses
-import subprocess
-import os.path
-import semver
-from typing import (
-    Optional,
-    Dict,
-    List,
-)
-import json
-import os
-
-
-SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
-NIXPKGS = os.path.abspath(os.path.join(SCRIPT_DIR, "../../../../"))
-
-
-OWNER = "LemmyNet"
-UI_REPO = "lemmy-ui"
-SERVER_REPO = "lemmy"
-
-
-@dataclasses.dataclass
-class Pin:
-    serverVersion: str
-    uiVersion: str
-    serverHash: str = ""
-    serverCargoHash: str = ""
-    uiHash: str = ""
-    uiPNPMDepsHash: str = ""
-
-    filename: Optional[str] = None
-
-    def write(self) -> None:
-        if not self.filename:
-            raise ValueError("No filename set")
-
-        with open(self.filename, "w") as fd:
-            pin = dataclasses.asdict(self)
-            del pin["filename"]
-            json.dump(pin, fd, indent=2)
-            fd.write("\n")
-
-
-def github_get(path: str) -> Dict:
-    """Send a GET request to GitHub, optionally adding GITHUB_TOKEN auth header"""
-    url = f"https://api.github.com/{path.lstrip('/')}"
-    print(f"Retrieving {url}")
-
-    req = Request(url)
-
-    if "GITHUB_TOKEN" in os.environ:
-        req.add_header("authorization", f"Bearer {os.environ['GITHUB_TOKEN']}")
-
-    with urlopen(req) as resp:
-        return json.loads(resp.read())
-
-
-def get_latest_release(owner: str, repo: str) -> str:
-    return github_get(f"/repos/{owner}/{repo}/releases/latest")["tag_name"]
-
-
-def prefetch_github(owner: str, repo: str, rev: str) -> str:
-    """Prefetch GitHub rev and return SRI hash"""
-    print(f"Prefetching {owner}/{repo}({rev})")
-
-    proc = subprocess.run(
-        ["nix-prefetch-github", owner, repo, "--rev", rev, "--fetch-submodules"],
-        check=True,
-        stdout=subprocess.PIPE,
-    )
-
-    return json.loads(proc.stdout)["hash"]
-
-
-def get_latest_tag(owner: str, repo: str, prerelease: bool = False) -> str:
-    """Get the latest tag from a GitHub Repo"""
-    tags: List[str] = []
-
-    # As the GitHub API doesn't have any notion of "latest" for tags we need to
-    # collect all of them and sort so we can figure out the latest one.
-    i = 0
-    while i <= 100:  # Prevent infinite looping
-        i += 1
-        resp = github_get(f"/repos/{owner}/{repo}/tags?page={i}")
-        if not resp:
-            break
-
-        # Filter out unparseable tags
-        for tag in resp:
-            try:
-                parsed = semver.Version.parse(tag["name"])
-                if (
-                    semver.Version.parse(tag["name"])
-                    and not prerelease
-                    and parsed.prerelease
-                ):  # Filter out release candidates
-                    continue
-            except ValueError:
-                continue
-            else:
-                tags.append(tag["name"])
-
-    # Sort and return latest
-    return sorted(tags, key=lambda name: semver.Version.parse(name))[-1]
-
-
-def get_fod_hash(attr: str) -> str:
-    """
-    Get fixed output hash for attribute.
-    This depends on a fixed output derivation with an empty hash.
-    """
-
-    print(f"Getting fixed output hash for {attr}")
-
-    proc = subprocess.run(["nix-build", NIXPKGS, "-A", attr], stderr=subprocess.PIPE)
-    if proc.returncode != 1:
-        raise ValueError("Expected nix-build to fail")
-
-    # Iterate list in reverse order so we get the "got:" line early
-    for line in proc.stderr.decode().split("\n")[::-1]:
-        cols = line.split()
-        if cols and cols[0] == "got:":
-            return cols[1]
-
-    raise ValueError("No fixed output hash found")
-
-
-def make_server_pin(pin: Pin, attr: str) -> None:
-    pin.serverHash = prefetch_github(OWNER, SERVER_REPO, pin.serverVersion)
-    pin.write()
-    pin.serverCargoHash = get_fod_hash(attr)
-    pin.write()
-
-
-def make_ui_pin(pin: Pin, attr: str) -> None:
-    pin.uiHash = prefetch_github(OWNER, UI_REPO, pin.uiVersion)
-    pin.write()
-    pin.uiPNPMDepsHash = get_fod_hash(attr)
-    pin.write()
-
-
-if __name__ == "__main__":
-    # Get server version
-    server_version = get_latest_tag(OWNER, SERVER_REPO)
-
-    # Get UI version (not always the same as lemmy-server)
-    ui_version = get_latest_tag(OWNER, UI_REPO)
-
-    pin = Pin(server_version, ui_version, filename=os.path.join(SCRIPT_DIR, "pin.json"))
-    make_server_pin(pin, "lemmy-server")
-    make_ui_pin(pin, "lemmy-ui")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3430803a582..590fa5d8f1e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7785,10 +7785,6 @@ with pkgs;
     kanidmWithSecretProvisioning_1_12
     ;
 
-  lemmy-server = callPackage ../servers/web-apps/lemmy/server.nix { };
-
-  lemmy-ui = callPackage ../servers/web-apps/lemmy/ui.nix { };
-
   mailmanPackages = recurseIntoAttrs (callPackage ../servers/mail/mailman { });
   inherit (mailmanPackages) mailman mailman-hyperkitty;
   mailman-web = mailmanPackages.web;
