From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] golem: 1.5.10 -> 1.6.4
Date: Wed, 25 Nov 2026 20:42:11 +0000
Message-ID: <593270.patch.09e61e86823c@nixpkgs.nixlore.dev>
In-Reply-To: <593270@nixpkgs.nixlore.dev>
References: <593270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593270/commits/09e61e86823cdbb93a1030c17767a541dfb0d140
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to 1.6.4 with the 1.6 build fixes:
- embed the built-in artifact manifest (GOLEM_BUILTIN_RELEASE=1)
- restore the implicit mac_address feature in golem-common
- add a custom update script

https://github.com/golemcloud/golem/releases/tag/v1.6.4
---
 pkgs/by-name/go/golem/package.nix | 62 +++++++++++++++++++++++--------
 pkgs/by-name/go/golem/update.nix  | 40 ++++++++++++++++++++
 2 files changed, 87 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/go/golem/update.nix

diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
index 75129dcc06b2..e54198300872 100644
--- a/pkgs/by-name/go/golem/package.nix
+++ b/pkgs/by-name/go/golem/package.nix
@@ -1,43 +1,59 @@
 {
   lib,
   fetchFromGitHub,
+  fetchurl,
   rustPlatform,
   writeShellScriptBin,
+  callPackage,
 
-  # nativeBuildInputs
   pkg-config,
   protobuf,
 
-  # buildInputs
   fontconfig,
   libgit2,
   openssl,
+  aws-lc,
   sqlite,
   zstd,
 
-  redis,
   versionCheckHook,
-  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "golem";
-  version = "1.5.10";
+  version = "1.6.4";
 
   src = fetchFromGitHub {
     owner = "golemcloud";
     repo = "golem";
     tag = "v${version}";
-    hash = "sha256-6a+OTIKDuo9ievCypGV/3jg4dNqMIHAC/EwYVTAaLUg=";
+    hash = "sha256-+KqCT3YGHYlVwF8llAv0yCtOD2rH/gMh/G5SqZYc5/k=";
   };
 
-  # Taker from https://github.com/golemcloud/golem/blob/v1.0.26/Makefile.toml#L399
+  # Manifest pinning the built-in tool plug-in WASMs (bash, python,
+  # filesystem-tools, ...), published as a release asset outside the tag.
+  # golem-registry-service's build.rs embeds it; the WASMs themselves are
+  # downloaded and sha256-verified on first boot.
+  builtinArtifactsManifest = fetchurl {
+    url = "https://github.com/golemcloud/golem/releases/download/v${version}/builtin-artifacts.release.json";
+    hash = "sha256-ji7uJDfH8h+1GirEjFEPiMQ0+hfiH93QFSz+iJf4Vm0=";
+  };
+
+  # Version substitution from upstream's Makefile.toml. Also restore
+  # golem-common's implicit mac_address feature, which `dep:mac_address`
+  # removes: cargo-auditable's rustc wrapper passes a bare
+  # `--features mac_address`, which cargo otherwise rejects, aborting the
+  # workspace metadata call that every build script needs.
   postPatch = ''
     grep -rl --include 'Cargo.toml' '0\.0\.0' | xargs sed -i "s/0\.0\.0/${version}/g"
+    substituteInPlace golem-common/Cargo.toml \
+      --replace-fail '    "dep:mac_address",' '    "mac_address",'
+    cp ${builtinArtifactsManifest} builtin-artifacts.release.json
   '';
 
-  # shadow_rs (used by golem-common) shells out to `git describe` during
-  # build.rs execution. The unpacked archive has no .git directory, so
-  # provide a stub `git` that returns the current tag.
+  # Embed the manifest above, like the official release binaries.
+  GOLEM_BUILTIN_RELEASE = "1";
+
+  # shadow_rs runs `git describe` in build.rs; the tarball has no .git.
   gitStub = writeShellScriptBin "git" ''
     case "$1" in
       describe) echo "v${version}"; exit 0 ;;
@@ -56,15 +72,29 @@ rustPlatform.buildRustPackage rec {
     fontconfig
     libgit2
     (lib.getDev openssl)
+    aws-lc
     sqlite
     zstd
   ];
 
-  cargoHash = "sha256-MmMaeRA+4W78UBtj0G3UW2IgLJW1R5FrrvyGqU/YoCc=";
+  cargoHash = "sha256-XMPtLqVBHi6GNV+Y/25+Gd8T882kT0uy0mEWkE1g9iU=";
 
-  # Tests are failing in the sandbox because of some redis integration tests
-  doCheck = false;
-  checkInputs = [ redis ];
+  # Unit tests only, like upstream's `unit-tests` task. The rest of the
+  # workspace's test suites are integration tests that need Redis, Postgres
+  # and built binaries.
+  cargoTestFlags = [
+    "--workspace"
+    "--exclude"
+    "golem-schema-derive"
+    "--lib"
+  ];
+
+  # Compares the embedded manifest with the checked-in fixture that upstream's
+  # release tests use; we embed the real release manifest instead.
+  checkFlags = [
+    "--skip"
+    "builtin_artifact_release_defaults_use_verified_cache"
+  ];
 
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -73,7 +103,9 @@ rustPlatform.buildRustPackage rec {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = nix-update-script { };
+    # nix-update only bumps version, src and cargoHash; the release manifest
+    # above needs its hash updated separately.
+    updateScript = lib.getExe (callPackage ./update.nix { });
   };
 
   meta = {
diff --git a/pkgs/by-name/go/golem/update.nix b/pkgs/by-name/go/golem/update.nix
new file mode 100644
index 000000000000..c38d538a830e
--- /dev/null
+++ b/pkgs/by-name/go/golem/update.nix
@@ -0,0 +1,40 @@
+{
+  writeShellApplication,
+  nix,
+  nix-update,
+  curl,
+  jq,
+  common-updater-scripts,
+}:
+
+writeShellApplication {
+  name = "update-golem";
+  runtimeInputs = [
+    curl
+    jq
+    nix
+    common-updater-scripts
+    nix-update
+  ];
+
+  text = ''
+    oldVersion=$(nix-instantiate --eval --strict -A "golem.version" | jq -e -r)
+
+    version=$(curl --fail ''${GITHUB_TOKEN:+ -H "Authorization: bearer $GITHUB_TOKEN"} \
+        -s "https://api.github.com/repos/golemcloud/golem/releases/latest" | jq -r ".tag_name")
+    version="''${version#v}"
+
+    if [[ "$oldVersion" == "$version" ]]; then
+        echo "Already up to date!"
+        exit 0
+    fi
+
+    # Update version and the built-in artifacts release manifest together:
+    # its URL is derived from `version`, so fix the (fixed-output fetchurl)
+    # manifest hash before anything evaluates the new version.
+    update-source-version golem "$version" --source-key=builtinArtifactsManifest
+
+    # Primary source (tag archive) + cargoHash.
+    nix-update golem --version="$version"
+  '';
+}
