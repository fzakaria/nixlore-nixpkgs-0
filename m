From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildGithubBinary: init
Date: Tue, 05 May 2026 21:42:53 +0000
Message-ID: <517036.patch.2c54662decf9@nixpkgs.nixlore.dev>
In-Reply-To: <517036@nixpkgs.nixlore.dev>
References: <517036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517036/commits/2c54662decf93f60c9fa22eadad0f28d40175982
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a generic builder for prebuilt-binary packages distributed via
GitHub Releases across multiple platforms. The caller provides GitHub
coordinates (owner, repo, optional tagPrefix) and a sources.json with
per-system asset filenames and sha256 hashes; the builder fetches the
right asset, dispatches unpacking based on file extension (tarball /
gzipped single binary / raw), installs the binary to $out/bin, and
runs autoPatchelfHook on Linux. An update script is attached to
passthru.updateScript automatically; it polls the latest GitHub
release and rewrites sources.json, deriving each per-platform asset
name from the previous filename by version substitution.

Inspired by the inline pattern used in pkgs/by-name/sc/scala-cli.
---
 pkgs/build-support/github-binary/default.nix | 130 +++++++++++++++++++
 pkgs/build-support/github-binary/update.nix  |  71 ++++++++++
 pkgs/top-level/all-packages.nix              |   2 +
 3 files changed, 203 insertions(+)
 create mode 100644 pkgs/build-support/github-binary/default.nix
 create mode 100644 pkgs/build-support/github-binary/update.nix

diff --git a/pkgs/build-support/github-binary/default.nix b/pkgs/build-support/github-binary/default.nix
new file mode 100644
index 000000000000..f6ff7e69f48c
--- /dev/null
+++ b/pkgs/build-support/github-binary/default.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  callPackage,
+}:
+
+{
+  pname,
+  owner,
+  repo,
+  sourcesJson,
+  tagPrefix ? "v",
+  ...
+}@args:
+
+let
+  sources = lib.importJSON sourcesJson;
+  inherit (sources) version assets;
+
+  asset =
+    assets.${stdenv.hostPlatform.system}
+      or (throw "buildGithubBinary: unsupported platform ${stdenv.hostPlatform.system} for ${pname}");
+
+  src = fetchurl {
+    url = "https://github.com/${owner}/${repo}/releases/download/${tagPrefix}${version}/${asset.asset}";
+    inherit (asset) sha256;
+  };
+
+  isTarball = lib.any (ext: lib.hasSuffix ext asset.asset) [
+    ".tar.gz"
+    ".tgz"
+    ".tar.xz"
+    ".tar.bz2"
+    ".tar.zst"
+  ];
+  isGzippedBinary = lib.hasSuffix ".gz" asset.asset && !lib.hasSuffix ".tar.gz" asset.asset;
+
+  mainProgram = args.meta.mainProgram or pname;
+
+  unpackPhase =
+    if isTarball then
+      ''
+        runHook preUnpack
+        tar -xf $src --strip-components=1
+        runHook postUnpack
+      ''
+    else if isGzippedBinary then
+      ''
+        runHook preUnpack
+        gzip -d < $src > ${mainProgram}
+        chmod +x ${mainProgram}
+        runHook postUnpack
+      ''
+    else
+      ''
+        runHook preUnpack
+        cp $src ${mainProgram}
+        chmod +x ${mainProgram}
+        runHook postUnpack
+      '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 ${mainProgram} $out/bin/${mainProgram}
+    runHook postInstall
+  '';
+
+  nixpkgsRoot = toString ../../..;
+  sourcesJsonAbsolute = toString sourcesJson;
+  sourcesJsonRelative =
+    if lib.hasPrefix (nixpkgsRoot + "/") sourcesJsonAbsolute then
+      lib.removePrefix (nixpkgsRoot + "/") sourcesJsonAbsolute
+    else
+      throw "buildGithubBinary: sourcesJson (${sourcesJsonAbsolute}) must live inside the nixpkgs tree (${nixpkgsRoot})";
+
+  updateScript = callPackage ./update.nix { } {
+    inherit
+      pname
+      owner
+      repo
+      tagPrefix
+      ;
+    sourcesJson = sourcesJsonRelative;
+    platforms = builtins.attrNames assets;
+  };
+
+  forwardedArgs = removeAttrs args [
+    "owner"
+    "repo"
+    "tagPrefix"
+    "sourcesJson"
+  ];
+
+  passthru = (args.passthru or { }) // {
+    inherit updateScript;
+  };
+
+  meta = {
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = builtins.attrNames assets;
+  }
+  // (args.meta or { });
+in
+stdenv.mkDerivation (
+  forwardedArgs
+  // {
+    inherit
+      pname
+      version
+      src
+      unpackPhase
+      installPhase
+      passthru
+      meta
+      ;
+
+    strictDeps = args.strictDeps or true;
+    __structuredAttrs = args.__structuredAttrs or true;
+
+    nativeBuildInputs =
+      (args.nativeBuildInputs or [ ]) ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
+
+    buildInputs =
+      (args.buildInputs or [ ]) ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc ];
+
+    dontStrip = args.dontStrip or true;
+  }
+)
diff --git a/pkgs/build-support/github-binary/update.nix b/pkgs/build-support/github-binary/update.nix
new file mode 100644
index 000000000000..5cf37250ff5f
--- /dev/null
+++ b/pkgs/build-support/github-binary/update.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  curl,
+  writeShellScript,
+  jq,
+  gnused,
+  git,
+  nix,
+  coreutils,
+}:
+{
+  pname,
+  owner,
+  repo,
+  tagPrefix,
+  sourcesJson,
+  platforms,
+}:
+
+writeShellScript "${pname}-update-script" ''
+  set -o errexit
+  PATH=${
+    lib.makeBinPath [
+      curl
+      jq
+      gnused
+      git
+      nix
+      coreutils
+    ]
+  }
+
+  nixpkgs=$(git rev-parse --show-toplevel)
+  sources_json="$nixpkgs/${sourcesJson}"
+  if [[ ! -f "$sources_json" ]]; then
+    echo "buildGithubBinary update: $sources_json not found (run from inside the nixpkgs checkout)" >&2
+    exit 1
+  fi
+
+  old_version=$(jq --raw-output ".version" < "$sources_json")
+  latest_version=$(curl -s "https://api.github.com/repos/${owner}/${repo}/releases?per_page=1" \
+    | jq --raw-output ".[0].tag_name" \
+    | sed 's/^${tagPrefix}//')
+
+  if [[ "$old_version" = "$latest_version" ]]; then
+      echo "${pname} is already at the latest version $latest_version."
+      exit 0
+  fi
+
+  platform_assets=()
+
+  for platform in ${lib.concatStringsSep " " platforms}; do
+    old_asset=$(jq --raw-output ".assets.\"$platform\".asset" < "$sources_json")
+    new_asset=''${old_asset//$old_version/$latest_version}
+    release_asset_url="https://github.com/${owner}/${repo}/releases/download/${tagPrefix}$latest_version/$new_asset"
+
+    asset_hash=$(nix-prefetch-url "$release_asset_url")
+
+    asset_object=$(jq --compact-output --null-input \
+      --arg asset "$new_asset" \
+      --arg sha256 "$asset_hash" \
+      --arg platform "$platform" \
+      '{asset: $asset, sha256: $sha256, platform: $platform}')
+    platform_assets+=("$asset_object")
+  done
+
+  printf '%s\n' "''${platform_assets[@]}" \
+    | jq -s "map ( { (.platform): . | del(.platform) }) | add" \
+    | jq --arg version "$latest_version" \
+        '{ version: $version, assets: . }' > "$sources_json"
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 947fcf6bc63e..477babfefc84 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4260,6 +4260,8 @@ with pkgs;
   openjdk = jdk;
   openjdk_headless = jdk_headless;
 
+  buildGithubBinary = callPackage ../build-support/github-binary { };
+
   graalvmPackages = recurseIntoAttrs (callPackage ../development/compilers/graalvm { });
   buildGraalvmNativeImage = callPackage ../build-support/build-graalvm-native-image { };
 
