From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dotnet: fix indentation in update scripts
Date: Tue, 12 May 2026 12:26:02 +0000
Message-ID: <519403.patch.cf1f85205d4e@nixpkgs.nixlore.dev>
In-Reply-To: <519403@nixpkgs.nixlore.dev>
References: <519403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519403/commits/cf1f85205d4ee4793811303ae62d62f90a40c689
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f72ac56df28d638720d76b98e845e3855a2031b8)
---
 .../compilers/dotnet/binary/update.sh         | 550 +++++++++---------
 .../compilers/dotnet/source/update.sh         | 254 ++++----
 2 files changed, 402 insertions(+), 402 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/binary/update.sh b/pkgs/development/compilers/dotnet/binary/update.sh
index 116fed9c9aad..63ad985e965f 100755
--- a/pkgs/development/compilers/dotnet/binary/update.sh
+++ b/pkgs/development/compilers/dotnet/binary/update.sh
@@ -10,94 +10,94 @@ trap 'exit 1' ERR
 rids=({linux-{,musl-}{arm,arm64,x64},osx-{arm64,x64},win-{arm64,x64,x86}})
 
 release () {
-    local content="$1"
-    local version="$2"
+  local content="$1"
+  local version="$2"
 
-    jq -er '.releases[] | select(."release-version" == "'"$version"'")' <<< "$content"
+  jq -er '.releases[] | select(."release-version" == "'"$version"'")' <<< "$content"
 }
 
 release_files () {
-    local release="$1"
-    local expr="$2"
+  local release="$1"
+  local expr="$2"
 
-    jq -er '[('"$expr"').files[] | select(.name | test("^.*.tar.gz$"))]' <<< "$release"
+  jq -er '[('"$expr"').files[] | select(.name | test("^.*.tar.gz$"))]' <<< "$release"
 }
 
 release_platform_attr () {
-    local release_files="$1"
-    local platform="$2"
-    local attr="$3"
+  local release_files="$1"
+  local platform="$2"
+  local attr="$3"
 
-    jq -r '.[] | select((.rid == "'"$platform"'") and (.name | contains("-composite-") or contains("-pack-") | not)) | ."'"$attr"'"' <<< "$release_files"
+  jq -r '.[] | select((.rid == "'"$platform"'") and (.name | contains("-composite-") or contains("-pack-") | not)) | ."'"$attr"'"' <<< "$release_files"
 }
 
 platform_sources () {
-    local release_files="$1"
+  local release_files="$1"
 
-    echo "srcs = {"
-    for rid in "${rids[@]}"; do
-        local url hash
+  echo "srcs = {"
+  for rid in "${rids[@]}"; do
+    local url hash
 
-        url=$(release_platform_attr "$release_files" "$rid" url)
-        hash=$(release_platform_attr "$release_files" "$rid" hash)
+    url=$(release_platform_attr "$release_files" "$rid" url)
+    hash=$(release_platform_attr "$release_files" "$rid" hash)
 
-        [[ -z "$url" || -z "$hash" ]] && continue
+    [[ -z "$url" || -z "$hash" ]] && continue
 
-        hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
+    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
 
-        echo "      $rid = {
+    echo "      $rid = {
         url = \"$url\";
         hash = \"$hash\";
       };"
-    done
-    echo "    };"
+  done
+  echo "    };"
 }
 
 nuget_index="$(curl -fsSL "https://api.nuget.org/v3/index.json")"
 
 get_nuget_resource() {
-    jq -er '.resources[] | select(."@type" == "'"$1"'")."@id"' <<<"$nuget_index"
+  jq -er '.resources[] | select(."@type" == "'"$1"'")."@id"' <<<"$nuget_index"
 }
 
 nuget_package_base_url="$(get_nuget_resource "PackageBaseAddress/3.0.0")"
 nuget_registration_base_url="$(get_nuget_resource "RegistrationsBaseUrl/3.6.0")"
 
 generate_package_list() {
-    local version="$1" indent="$2"
-    shift 2
-    local pkgs=( "$@" ) pkg url hash catalog_url catalog hash_algorithm
-
-    for pkg in "${pkgs[@]}"; do
-        url=${nuget_package_base_url}${pkg,,}/${version,,}/${pkg,,}.${version,,}.nupkg
-
-        if hash=$(curl -s --head "$url" -o /dev/null -w '%header{x-ms-meta-sha512}') && [[ -n "$hash" ]]; then
-            # Undocumented fast path for nuget.org
-            # https://github.com/NuGet/NuGetGallery/issues/9433#issuecomment-1472286080
-            hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
-        elif {
-            catalog_url=$(curl -sL --compressed "${nuget_registration_base_url}${pkg,,}/${version,,}.json" | jq -r ".catalogEntry") && [[ -n "$catalog_url" ]] &&
-            catalog=$(curl -sL "$catalog_url") && [[ -n "$catalog" ]] &&
-            hash_algorithm="$(jq -er '.packageHashAlgorithm' <<<"$catalog")"&& [[ -n "$hash_algorithm" ]] &&
-            hash=$(jq -er '.packageHash' <<<"$catalog") && [[ -n "$hash" ]]
-        }; then
-            # Documented but slower path (requires 2 requests)
-            hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo "${hash_algorithm,,}" "$hash")
-        elif hash=$(nix-prefetch-url "$url" --type sha512); then
-            # Fallback to downloading and hashing locally
-            echo "Failed to fetch hash from nuget for $url, falling back to downloading locally" >&2
-            hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
-        else
-            echo "Failed to fetch hash for $url" >&2
-            exit 1
-        fi
-
-        echo "$indent(fetchNupkg { pname = \"${pkg}\"; version = \"${version}\"; hash = \"${hash}\"; })"
-    done
+  local version="$1" indent="$2"
+  shift 2
+  local pkgs=( "$@" ) pkg url hash catalog_url catalog hash_algorithm
+
+  for pkg in "${pkgs[@]}"; do
+    url=${nuget_package_base_url}${pkg,,}/${version,,}/${pkg,,}.${version,,}.nupkg
+
+    if hash=$(curl -s --head "$url" -o /dev/null -w '%header{x-ms-meta-sha512}') && [[ -n "$hash" ]]; then
+      # Undocumented fast path for nuget.org
+      # https://github.com/NuGet/NuGetGallery/issues/9433#issuecomment-1472286080
+      hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
+    elif {
+      catalog_url=$(curl -sL --compressed "${nuget_registration_base_url}${pkg,,}/${version,,}.json" | jq -r ".catalogEntry") && [[ -n "$catalog_url" ]] &&
+        catalog=$(curl -sL "$catalog_url") && [[ -n "$catalog" ]] &&
+        hash_algorithm="$(jq -er '.packageHashAlgorithm' <<<"$catalog")"&& [[ -n "$hash_algorithm" ]] &&
+        hash=$(jq -er '.packageHash' <<<"$catalog") && [[ -n "$hash" ]]
+    }; then
+      # Documented but slower path (requires 2 requests)
+      hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo "${hash_algorithm,,}" "$hash")
+    elif hash=$(nix-prefetch-url "$url" --type sha512); then
+      # Fallback to downloading and hashing locally
+      echo "Failed to fetch hash from nuget for $url, falling back to downloading locally" >&2
+      hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha512 "$hash")
+    else
+      echo "Failed to fetch hash for $url" >&2
+      exit 1
+    fi
+
+    echo "$indent(fetchNupkg { pname = \"${pkg}\"; version = \"${version}\"; hash = \"${hash}\"; })"
+  done
 }
 
 versionAtLeast () {
-    local cur_version=$1 min_version=$2
-    printf "%s\0%s" "$min_version" "$cur_version" | sort -zVC
+  local cur_version=$1 min_version=$2
+  printf "%s\0%s" "$min_version" "$cur_version" | sort -zVC
 }
 
 # These packages are implicitly references by the build process,
@@ -123,120 +123,120 @@ versionAtLeast () {
 # This should not happend in minor or bugfix updates, but probably happens
 # with every new major .NET release.
 aspnetcore_packages () {
-    local version=$1
-    local pkgs=(
-        Microsoft.AspNetCore.App.Ref
+  local version=$1
+  local pkgs=(
+    Microsoft.AspNetCore.App.Ref
+  )
+
+  if versionAtLeast "$version" 10; then
+    pkgs+=(
+      Microsoft.AspNetCore.App.Internal.Assets
     )
+  fi
 
-    if versionAtLeast "$version" 10; then
-        pkgs+=(
-            Microsoft.AspNetCore.App.Internal.Assets
-        )
-    fi
-
-    generate_package_list "$version" '    ' "${pkgs[@]}"
+  generate_package_list "$version" '    ' "${pkgs[@]}"
 }
 
 aspnetcore_target_packages () {
-    local version=$1
-    local rid=$2
-    local pkgs=(
-        "Microsoft.AspNetCore.App.Runtime.$rid"
-    )
+  local version=$1
+  local rid=$2
+  local pkgs=(
+    "Microsoft.AspNetCore.App.Runtime.$rid"
+  )
 
-    generate_package_list "$version" '      ' "${pkgs[@]}"
+  generate_package_list "$version" '      ' "${pkgs[@]}"
 }
 
 netcore_packages () {
-    local version=$1
-    local pkgs=(
-        Microsoft.NETCore.DotNetAppHost
-        Microsoft.NETCore.App.Ref
+  local version=$1
+  local pkgs=(
+    Microsoft.NETCore.DotNetAppHost
+    Microsoft.NETCore.App.Ref
+  )
+
+  if ! versionAtLeast "$version" 9; then
+    pkgs+=(
+      Microsoft.NETCore.DotNetHost
+      Microsoft.NETCore.DotNetHostPolicy
+      Microsoft.NETCore.DotNetHostResolver
     )
+  fi
 
-    if ! versionAtLeast "$version" 9; then
-        pkgs+=(
-            Microsoft.NETCore.DotNetHost
-            Microsoft.NETCore.DotNetHostPolicy
-            Microsoft.NETCore.DotNetHostResolver
-        )
-    fi
-
-    if versionAtLeast "$version" 7; then
-        pkgs+=(
-            Microsoft.DotNet.ILCompiler
-        )
-    fi
+  if versionAtLeast "$version" 7; then
+    pkgs+=(
+      Microsoft.DotNet.ILCompiler
+    )
+  fi
 
-    if versionAtLeast "$version" 8; then
-        pkgs+=(
-            Microsoft.NET.ILLink.Tasks
-        )
-    fi
+  if versionAtLeast "$version" 8; then
+    pkgs+=(
+      Microsoft.NET.ILLink.Tasks
+    )
+  fi
 
-    generate_package_list "$version" '    ' "${pkgs[@]}"
+  generate_package_list "$version" '    ' "${pkgs[@]}"
 }
 
 netcore_host_packages () {
-    local version=$1
-    local rid=$2
-    local pkgs=(
-        "Microsoft.NETCore.App.Crossgen2.$rid"
+  local version=$1
+  local rid=$2
+  local pkgs=(
+    "Microsoft.NETCore.App.Crossgen2.$rid"
+  )
+
+  local min_ilcompiler=
+  case "$rid" in
+    linux-musl-arm) ;;
+    linux-arm) ;;
+    win-x86) ;;
+    osx-arm64) min_ilcompiler=8 ;;
+    *) min_ilcompiler=7 ;;
+  esac
+
+  if [[ -n "$min_ilcompiler" ]] && versionAtLeast "$version" "$min_ilcompiler"; then
+    pkgs+=(
+      "runtime.$rid.Microsoft.DotNet.ILCompiler"
     )
+  fi
 
-    local min_ilcompiler=
-    case "$rid" in
-        linux-musl-arm) ;;
-        linux-arm) ;;
-        win-x86) ;;
-        osx-arm64) min_ilcompiler=8 ;;
-        *) min_ilcompiler=7 ;;
-    esac
-
-    if [[ -n "$min_ilcompiler" ]] && versionAtLeast "$version" "$min_ilcompiler"; then
-        pkgs+=(
-            "runtime.$rid.Microsoft.DotNet.ILCompiler"
-        )
-    fi
-
-    generate_package_list "$version" '      ' "${pkgs[@]}"
+  generate_package_list "$version" '      ' "${pkgs[@]}"
 }
 
 netcore_target_packages () {
-    local version=$1
-    local rid=$2
-    local pkgs=(
-        "Microsoft.NETCore.App.Host.$rid"
-        "Microsoft.NETCore.App.Runtime.$rid"
-        "runtime.$rid.Microsoft.NETCore.DotNetAppHost"
+  local version=$1
+  local rid=$2
+  local pkgs=(
+    "Microsoft.NETCore.App.Host.$rid"
+    "Microsoft.NETCore.App.Runtime.$rid"
+    "runtime.$rid.Microsoft.NETCore.DotNetAppHost"
+  )
+
+  if ! versionAtLeast "$version" 9; then
+    pkgs+=(
+      "runtime.$rid.Microsoft.NETCore.DotNetHost"
+      "runtime.$rid.Microsoft.NETCore.DotNetHostPolicy"
+      "runtime.$rid.Microsoft.NETCore.DotNetHostResolver"
     )
+    case "$rid" in
+      linux-musl-arm*) ;;
+      win-arm64) ;;
+      *) pkgs+=(
+           "Microsoft.NETCore.App.Runtime.Mono.$rid"
+         ) ;;
+    esac
+  fi
 
-    if ! versionAtLeast "$version" 9; then
-        pkgs+=(
-            "runtime.$rid.Microsoft.NETCore.DotNetHost"
-            "runtime.$rid.Microsoft.NETCore.DotNetHostPolicy"
-            "runtime.$rid.Microsoft.NETCore.DotNetHostResolver"
-        )
-        case "$rid" in
-            linux-musl-arm*) ;;
-            win-arm64) ;;
-            *) pkgs+=(
-                     "Microsoft.NETCore.App.Runtime.Mono.$rid"
-                 ) ;;
-        esac
-    fi
-
-    if versionAtLeast "$version" 10; then
-        pkgs+=(
-            "Microsoft.NETCore.App.Runtime.NativeAOT.$rid"
-        )
-    fi
+  if versionAtLeast "$version" 10; then
+    pkgs+=(
+      "Microsoft.NETCore.App.Runtime.NativeAOT.$rid"
+    )
+  fi
 
-    generate_package_list "$version" '      ' "${pkgs[@]}"
+  generate_package_list "$version" '      ' "${pkgs[@]}"
 }
 
 usage () {
-    echo "Usage: $pname [[--sdk] [-o output] sem-version] ...
+  echo "Usage: $pname [[--sdk] [-o output] sem-version] ...
 Get updated dotnet src (platform - url & sha512) expressions for specified versions
 
 Exit codes:
@@ -251,61 +251,61 @@ Examples:
 }
 
 update() {
-    local -r sem_version=$1 sdk=$2
-    local output=$3
-
-    local patch_specified=false
-    # Check if a patch was specified as an argument.
-    # If so, generate file for the specific version.
-    # If only x.y version was provided, get the latest patch
-    # version of the given x.y version.
-    if [[ "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}\.[0-9]{1,} ]]; then
-        patch_specified=true
-    elif [[ ! "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}$ ]]; then
-        usage
-        return 1
-    fi
-
-    : ${output:="$(realpath "$(dirname "${BASH_SOURCE[0]}")")"/../$sem_version/releases.nix}
-    echo "Generating $output"
-
-    # Make sure the x.y version is properly passed to .NET release metadata url.
-    # Then get the json file and parse it to find the latest patch release.
-    local major_minor content major_minor_patch
-    major_minor=$(sed 's/^\([0-9]*\.[0-9]*\).*$/\1/' <<< "$sem_version")
-    content=$(curl -fsSL https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/"$major_minor"/releases.json)
-    if [[ -n $sdk ]]; then
-        trap '' ERR
-        major_minor_patch=$(
-            jq -er --arg version "$sem_version" '
+  local -r sem_version=$1 sdk=$2
+  local output=$3
+
+  local patch_specified=false
+  # Check if a patch was specified as an argument.
+  # If so, generate file for the specific version.
+  # If only x.y version was provided, get the latest patch
+  # version of the given x.y version.
+  if [[ "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}\.[0-9]{1,} ]]; then
+    patch_specified=true
+  elif [[ ! "$sem_version" =~ ^[0-9]{1,}\.[0-9]{1,}$ ]]; then
+    usage
+    return 1
+  fi
+
+  : ${output:="$(realpath "$(dirname "${BASH_SOURCE[0]}")")"/../$sem_version/releases.nix}
+  echo "Generating $output"
+
+  # Make sure the x.y version is properly passed to .NET release metadata url.
+  # Then get the json file and parse it to find the latest patch release.
+  local major_minor content major_minor_patch
+  major_minor=$(sed 's/^\([0-9]*\.[0-9]*\).*$/\1/' <<< "$sem_version")
+  content=$(curl -fsSL https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/"$major_minor"/releases.json)
+  if [[ -n $sdk ]]; then
+    trap '' ERR
+    major_minor_patch=$(
+      jq -er --arg version "$sem_version" '
                 .releases[] |
                 select(.sdks[].version == $version) |
                 ."release-version"' <<< "$content" || if [[ $? == 4 ]]; then exit 2; else exit 1; fi)
-        trap 'exit 1' ERR
-    else
-        major_minor_patch=$([ "$patch_specified" == true ] && echo "$sem_version" || jq -er '."latest-release"' <<< "$content")
-    fi
-    local major_minor_underscore=${major_minor/./_}
-
-    local release_content aspnetcore_version runtime_version
-    local -a sdk_versions
-
-    release_content=$(release "$content" "$major_minor_patch")
-    aspnetcore_version=$(jq -er '."aspnetcore-runtime".version' <<< "$release_content")
-    runtime_version=$(jq -er '.runtime.version' <<< "$release_content")
-
-    if [[ -n $sdk ]]; then
-        sdk_versions=("$sem_version")
-    else
-        mapfile -t sdk_versions < <(jq -er '.sdks[] | .version' <<< "$release_content" | sort -rn)
-    fi
-
-    # If patch was not specified, check if the package is already the latest version
-    # If it is, exit early
-    if [ "$patch_specified" == false ] && [ -f "$output" ]; then
-        local -a versions
-        IFS= readarray -d '' versions < <(
-            nix-instantiate --eval --json -E "{ output }: with (import output {
+    trap 'exit 1' ERR
+  else
+    major_minor_patch=$([ "$patch_specified" == true ] && echo "$sem_version" || jq -er '."latest-release"' <<< "$content")
+  fi
+  local major_minor_underscore=${major_minor/./_}
+
+  local release_content aspnetcore_version runtime_version
+  local -a sdk_versions
+
+  release_content=$(release "$content" "$major_minor_patch")
+  aspnetcore_version=$(jq -er '."aspnetcore-runtime".version' <<< "$release_content")
+  runtime_version=$(jq -er '.runtime.version' <<< "$release_content")
+
+  if [[ -n $sdk ]]; then
+    sdk_versions=("$sem_version")
+  else
+    mapfile -t sdk_versions < <(jq -er '.sdks[] | .version' <<< "$release_content" | sort -rn)
+  fi
+
+  # If patch was not specified, check if the package is already the latest version
+  # If it is, exit early
+  if [ "$patch_specified" == false ] && [ -f "$output" ]; then
+    local -a versions
+    IFS= readarray -d '' versions < <(
+      nix-instantiate --eval --json -E "{ output }: with (import output {
                 buildAspNetCore = { ... }: {};
                 buildNetSdk = { version, ... }: { inherit version; };
                 buildNetRuntime = { version, ... }: { inherit version; };
@@ -314,54 +314,54 @@ update() {
                 runtime_${major_minor_underscore}.version
                 sdk_${major_minor_underscore}.version
             ]" --argstr output "$output" | jq -e --raw-output0 .[])
-        if [[ "${versions[0]}" == "$major_minor_patch" && "${versions[1]}" == "${sdk_versions[0]}" ]]; then
-            echo "Nothing to update."
-            return
-        fi
+    if [[ "${versions[0]}" == "$major_minor_patch" && "${versions[1]}" == "${sdk_versions[0]}" ]]; then
+      echo "Nothing to update."
+      return
     fi
+  fi
 
-    local aspnetcore_files runtime_files
-    aspnetcore_files="$(release_files "$release_content" .\"aspnetcore-runtime\")"
-    runtime_files="$(release_files "$release_content" .runtime)"
+  local aspnetcore_files runtime_files
+  aspnetcore_files="$(release_files "$release_content" .\"aspnetcore-runtime\")"
+  runtime_files="$(release_files "$release_content" .runtime)"
 
-    local channel_version support_phase
-    channel_version=$(jq -er '."channel-version"' <<< "$content")
-    support_phase=$(jq -er '."support-phase"' <<< "$content")
+  local channel_version support_phase
+  channel_version=$(jq -er '."channel-version"' <<< "$content")
+  support_phase=$(jq -er '."support-phase"' <<< "$content")
 
-    local aspnetcore_sources runtime_sources
-    aspnetcore_sources="$(platform_sources "$aspnetcore_files")"
-    runtime_sources="$(platform_sources "$runtime_files")"
+  local aspnetcore_sources runtime_sources
+  aspnetcore_sources="$(platform_sources "$aspnetcore_files")"
+  runtime_sources="$(platform_sources "$runtime_files")"
 
-    result=$(mktemp -t dotnet-XXXXXX.nix)
-    trap "rm -f $result" TERM INT EXIT
+  result=$(mktemp -t dotnet-XXXXXX.nix)
+  trap "rm -f $result" TERM INT EXIT
 
-    (
-        echo "{ buildAspNetCore, buildNetRuntime, buildNetSdk, fetchNupkg }:
+  (
+    echo "{ buildAspNetCore, buildNetRuntime, buildNetSdk, fetchNupkg }:
 
 # v$channel_version ($support_phase)
 
 let
   commonPackages = ["
-        aspnetcore_packages "${aspnetcore_version}"
-        netcore_packages "${runtime_version}"
-        echo "  ];
+    aspnetcore_packages "${aspnetcore_version}"
+    netcore_packages "${runtime_version}"
+    echo "  ];
 
   hostPackages = {"
-        for rid in "${rids[@]}"; do
-            echo "    $rid = ["
-            netcore_host_packages "${runtime_version}" "$rid"
-            echo "    ];"
-        done
-        echo "  };
+    for rid in "${rids[@]}"; do
+      echo "    $rid = ["
+      netcore_host_packages "${runtime_version}" "$rid"
+      echo "    ];"
+    done
+    echo "  };
 
   targetPackages = {"
-        for rid in "${rids[@]}"; do
-            echo "    $rid = ["
-            aspnetcore_target_packages "${aspnetcore_version}" "$rid"
-            netcore_target_packages "${runtime_version}" "$rid"
-            echo "    ];"
-        done
-        echo "  };
+    for rid in "${rids[@]}"; do
+      echo "    $rid = ["
+      aspnetcore_target_packages "${aspnetcore_version}" "$rid"
+      netcore_target_packages "${runtime_version}" "$rid"
+      echo "    ];"
+    done
+    echo "  };
 
 in rec {
   release_$major_minor_underscore = \"$major_minor_patch\";
@@ -376,22 +376,22 @@ in rec {
     $runtime_sources
   };"
 
-        local -A feature_bands
-        unset latest_sdk
-
-        for sdk_version in "${sdk_versions[@]}"; do
-            local sdk_base_version=${sdk_version%-*}
-            local feature_band=${sdk_base_version:0:-2}xx
-            # sometimes one release has e.g. both 8.0.202 and 8.0.203
-            [[ ! ${feature_bands[$feature_band]+true} ]] || continue
-            feature_bands[$feature_band]=$sdk_version
-            local sdk_files sdk_sources
-            sdk_files="$(release_files "$release_content" ".sdks[] | select(.version == \"$sdk_version\")")"
-            sdk_sources="$(platform_sources "$sdk_files")"
-            local sdk_attrname=sdk_${feature_band//./_}
-            [[ -v latest_sdk ]] || local latest_sdk=$sdk_attrname
-
-            echo "
+    local -A feature_bands
+    unset latest_sdk
+
+    for sdk_version in "${sdk_versions[@]}"; do
+      local sdk_base_version=${sdk_version%-*}
+      local feature_band=${sdk_base_version:0:-2}xx
+      # sometimes one release has e.g. both 8.0.202 and 8.0.203
+      [[ ! ${feature_bands[$feature_band]+true} ]] || continue
+      feature_bands[$feature_band]=$sdk_version
+      local sdk_files sdk_sources
+      sdk_files="$(release_files "$release_content" ".sdks[] | select(.version == \"$sdk_version\")")"
+      sdk_sources="$(platform_sources "$sdk_files")"
+      local sdk_attrname=sdk_${feature_band//./_}
+      [[ -v latest_sdk ]] || local latest_sdk=$sdk_attrname
+
+      echo "
   $sdk_attrname = buildNetSdk {
     version = \"${sdk_version}\";
     $sdk_sources
@@ -399,49 +399,49 @@ in rec {
     runtime = runtime_$major_minor_underscore;
     aspnetcore = aspnetcore_$major_minor_underscore;
   };"
-        done
+    done
 
-        if [[ -n $sdk ]]; then
-            echo "
+    if [[ -n $sdk ]]; then
+      echo "
   sdk = sdk_$major_minor_underscore;
 "
-        fi
+    fi
 
-        echo "
+    echo "
   sdk_$major_minor_underscore = $latest_sdk;
 }"
-        )> "$result"
+  )> "$result"
 
-    nixfmt "$result"
-    mkdir -p "$(dirname -- "$output")"
-    cp "$result" "$output"
-    echo "Generated $output"
+  nixfmt "$result"
+  mkdir -p "$(dirname -- "$output")"
+  cp "$result" "$output"
+  echo "Generated $output"
 }
 
 main () {
-    local pname sdk output
-    pname=$(basename "$0")
-
-        sdk=
-        output=
-
-        while [ $# -gt 0 ]; do
-            case $1 in
-                --sdk)
-                    shift
-                    sdk=1
-                    ;;
-                -o)
-                    shift
-                    output=$1
-                    shift
-                    ;;
-                *)
-                    update "$1" "$sdk" "$output"
-                    shift
-                    ;;
-            esac
-        done
+  local pname sdk output
+  pname=$(basename "$0")
+
+  sdk=
+  output=
+
+  while [ $# -gt 0 ]; do
+    case $1 in
+      --sdk)
+        shift
+        sdk=1
+        ;;
+      -o)
+        shift
+        output=$1
+        shift
+        ;;
+      *)
+        update "$1" "$sdk" "$output"
+        shift
+        ;;
+    esac
+  done
 }
 
 main "$@"
diff --git a/pkgs/development/compilers/dotnet/source/update.sh b/pkgs/development/compilers/dotnet/source/update.sh
index fc78d31aab08..585f45e71f19 100755
--- a/pkgs/development/compilers/dotnet/source/update.sh
+++ b/pkgs/development/compilers/dotnet/source/update.sh
@@ -3,30 +3,30 @@
 set -euo pipefail
 
 updateSdk() {
-    tag=${1-}
+  tag=${1-}
 
-    if [[ -n $tag ]]; then
-        query=$(cat <<EOF
+  if [[ -n $tag ]]; then
+    query=$(cat <<EOF
             map(
                 select(
                     (.tag_name == "$tag"))) |
             first
 EOF
-        )
-    else
-        sdkVersionPrefix=$channel.1
+         )
+  else
+    sdkVersionPrefix=$channel.1
 
-        query=$(cat <<EOF
+    query=$(cat <<EOF
             map(
                 select(
                     .draft == false and
                     (.tag_name | startswith("v$sdkVersionPrefix")))) |
             first
 EOF
-        )
-    fi
+         )
+  fi
 
-    query="$query "$(cat <<EOF
+  query="$query "$(cat <<EOF
         | (
             .tag_name,
             (.assets |
@@ -39,152 +39,152 @@ EOF
                 select(.name | endswith(".tar.gz.sig")) |
                 .browser_download_url))
 EOF
-    )
+       )
 
-    (
-        curl -fsSL https://api.github.com/repos/dotnet/dotnet/releases | \
-        jq -er "$query" \
-    ) | (
-        read tagName
-        read releaseUrl
-        read sigUrl
+  (
+    curl -fsSL https://api.github.com/repos/dotnet/dotnet/releases | \
+      jq -er "$query" \
+      ) | (
+    read tagName
+    read releaseUrl
+    read sigUrl
 
-        release=${tagName#*.*.}
-        band=${release:0:1}xx
+    release=${tagName#*.*.}
+    band=${release:0:1}xx
 
-        output="$(dirname "${BASH_SOURCE[0]}")"/../"$channel"
+    output="$(dirname "${BASH_SOURCE[0]}")"/../"$channel"
 
-        if [[ $band != 1xx ]]; then
-          output+=/$band
-        fi
+    if [[ $band != 1xx ]]; then
+      output+=/$band
+    fi
 
-        mkdir -p "$output"
+    mkdir -p "$output"
 
-        [[ ! -e "$output"/release.json || $(jq -r .tag "$output"/release.json) != "$tagName" ]] || {
-            >&2 echo "release is already $tagName"
-            exit
-        }
+    [[ ! -e "$output"/release.json || $(jq -r .tag "$output"/release.json) != "$tagName" ]] || {
+      >&2 echo "release is already $tagName"
+      exit
+    }
 
-        # TMPDIR might be really long, which breaks gpg
-        tmp="$(TMPDIR=/tmp mktemp -d)"
-        trap 'rm -rf "$tmp"' EXIT
+    # TMPDIR might be really long, which breaks gpg
+    tmp="$(TMPDIR=/tmp mktemp -d)"
+    trap 'rm -rf "$tmp"' EXIT
 
-        cd "$tmp"
+    cd "$tmp"
 
-        curl -fsSL "$releaseUrl" -o release.json
+    curl -fsSL "$releaseUrl" -o release.json
 
-        tarballUrl=https://github.com/dotnet/dotnet/archive/refs/tags/$tagName.tar.gz
+    tarballUrl=https://github.com/dotnet/dotnet/archive/refs/tags/$tagName.tar.gz
 
-        mapfile -t prefetch < <(nix-prefetch-url --print-path "$tarballUrl")
-        tarballHash=$(nix-hash --to-sri --type sha256 "${prefetch[0]}")
-        tarball=${prefetch[1]}
+    mapfile -t prefetch < <(nix-prefetch-url --print-path "$tarballUrl")
+    tarballHash=$(nix-hash --to-sri --type sha256 "${prefetch[0]}")
+    tarball=${prefetch[1]}
 
-        # recent dotnet 10 releases don't have a signature for the github tarball
-        if [[ ! $sigUrl = */dotnet-source-* ]]; then
-          curl -fssL "$sigUrl" -o release.sig
-          curl -fssLO https://dotnet.microsoft.com/download/dotnet/release-key-2023.asc
-          echo '17aebc401e7999dd0642fa06d23780eba15bd916ebb118454f34db5c85f7194a  release-key-2023.asc' |
-            sha256sum -c
+    # recent dotnet 10 releases don't have a signature for the github tarball
+    if [[ ! $sigUrl = */dotnet-source-* ]]; then
+      curl -fssL "$sigUrl" -o release.sig
+      curl -fssLO https://dotnet.microsoft.com/download/dotnet/release-key-2023.asc
+      echo '17aebc401e7999dd0642fa06d23780eba15bd916ebb118454f34db5c85f7194a  release-key-2023.asc' |
+        sha256sum -c
 
-          (
-              export GNUPGHOME=$PWD/.gnupg
-              mkdir -m 700 -p $GNUPGHOME
-              trap 'gpgconf --kill all' EXIT
-              gpg --no-autostart --batch --import release-key-2023.asc
-              gpg --no-autostart --batch --verify release.sig "$tarball"
-          )
-        fi
+      (
+        export GNUPGHOME=$PWD/.gnupg
+        mkdir -m 700 -p $GNUPGHOME
+        trap 'gpgconf --kill all' EXIT
+        gpg --no-autostart --batch --import release-key-2023.asc
+        gpg --no-autostart --batch --verify release.sig "$tarball"
+      )
+    fi
 
-        tar --strip-components=1 --no-wildcards-match-slash --wildcards -xzf "$tarball" \*/eng/Versions.props \*/global.json \*/prep\*.sh
-        artifactsVersion=$(xq -r '.Project.PropertyGroup |
+    tar --strip-components=1 --no-wildcards-match-slash --wildcards -xzf "$tarball" \*/eng/Versions.props \*/global.json \*/prep\*.sh
+    artifactsVersion=$(xq -r '.Project.PropertyGroup |
             map(select(.PrivateSourceBuiltArtifactsVersion))
             | .[] | .PrivateSourceBuiltArtifactsVersion' eng/Versions.props)
 
-        if [[ "$artifactsVersion" != "" ]]; then
-            artifactVar=$(grep ^defaultArtifactsRid= prep-source-build.sh)
-            eval "$artifactVar"
+    if [[ "$artifactsVersion" != "" ]]; then
+      artifactVar=$(grep ^defaultArtifactsRid= prep-source-build.sh)
+      eval "$artifactVar"
 
-            artifactsFile=Private.SourceBuilt.Artifacts.$artifactsVersion.$defaultArtifactsRid.tar.gz
+      artifactsFile=Private.SourceBuilt.Artifacts.$artifactsVersion.$defaultArtifactsRid.tar.gz
 
-            dotnetBuildUrl=https://builds.dotnet.microsoft.com/
+      dotnetBuildUrl=https://builds.dotnet.microsoft.com/
 
-            if [[ $major -ge 10 ]]; then
-                dotnetBuildUrl+=dotnet/source-build
-            else
-                dotnetBuildUrl+=source-built-artifacts/assets
-            fi
+      if [[ $major -ge 10 ]]; then
+        dotnetBuildUrl+=dotnet/source-build
+      else
+        dotnetBuildUrl+=source-built-artifacts/assets
+      fi
 
-            artifactsUrl=$dotnetBuildUrl/$artifactsFile
+      artifactsUrl=$dotnetBuildUrl/$artifactsFile
 
-            curl -fsSL "$artifactsUrl" --head || {
-              [[ $? == 22 ]]
-              artifactsUrl=https://ci.dot.net/public/source-build/$artifactsFile
-            }
-        else
-            artifactsUrl=$(xq -r '.Project.PropertyGroup |
+      curl -fsSL "$artifactsUrl" --head || {
+        [[ $? == 22 ]]
+        artifactsUrl=https://ci.dot.net/public/source-build/$artifactsFile
+      }
+    else
+      artifactsUrl=$(xq -r '.Project.PropertyGroup |
                 map(select(.PrivateSourceBuiltArtifactsUrl))
                 | .[] | .PrivateSourceBuiltArtifactsUrl' eng/Versions.props)
-            artifactsUrl="${artifactsUrl/dotnetcli.azureedge.net/builds.dotnet.microsoft.com}"
-        fi
-
-        artifactsHash=$(nix-prefetch-url "$artifactsUrl")
-        artifactsHash=$(nix-hash --to-sri --type sha256 "$artifactsHash")
-
-        sdkVersion=$(jq -er .tools.dotnet global.json)
-
-        # below needs to be run in nixpkgs because toOutputPath uses relative paths
-        cd -
-
-        cp "$tmp"/release.json "$output"
-
-        jq --null-input \
-            --arg _0 "$tarballHash" \
-            --arg _1 "$artifactsUrl" \
-            --arg _2 "$artifactsHash" \
-            '{
-                "tarballHash": $_0,
-                "artifactsUrl": $_1,
-                "artifactsHash": $_2,
-            }' > "$output"/release-info.json
-
-        if [[ $band == 1xx ]]; then
-            getBootstrap() {
-                pkgs/development/compilers/dotnet/binary/update.sh \
-                    -o "$output"/bootstrap-sdk.nix --sdk "$1" >&2
-            }
-
-            getBootstrap "$sdkVersion" || if [[ $? == 2 ]]; then
-                >&2 echo "WARNING: bootstrap sdk missing, attempting to bootstrap with self"
-                getBootstrap "$(jq -er .sdkVersion "$tmp"/release.json)"
-            else
-                exit 1
-            fi
-
-            $(nix-build -A dotnetCorePackages.dotnet_$major.vmr.fetch-deps --no-out-link) >&2
-        fi
-    )
+      artifactsUrl="${artifactsUrl/dotnetcli.azureedge.net/builds.dotnet.microsoft.com}"
+    fi
+
+    artifactsHash=$(nix-prefetch-url "$artifactsUrl")
+    artifactsHash=$(nix-hash --to-sri --type sha256 "$artifactsHash")
+
+    sdkVersion=$(jq -er .tools.dotnet global.json)
+
+    # below needs to be run in nixpkgs because toOutputPath uses relative paths
+    cd -
+
+    cp "$tmp"/release.json "$output"
+
+    jq --null-input \
+       --arg _0 "$tarballHash" \
+       --arg _1 "$artifactsUrl" \
+       --arg _2 "$artifactsHash" \
+       '{
+          "tarballHash": $_0,
+          "artifactsUrl": $_1,
+          "artifactsHash": $_2,
+        }' > "$output"/release-info.json
+
+    if [[ $band == 1xx ]]; then
+      getBootstrap() {
+        pkgs/development/compilers/dotnet/binary/update.sh \
+          -o "$output"/bootstrap-sdk.nix --sdk "$1" >&2
+      }
+
+      getBootstrap "$sdkVersion" || if [[ $? == 2 ]]; then
+        >&2 echo "WARNING: bootstrap sdk missing, attempting to bootstrap with self"
+        getBootstrap "$(jq -er .sdkVersion "$tmp"/release.json)"
+      else
+        exit 1
+      fi
+
+      $(nix-build -A dotnetCorePackages.dotnet_$major.vmr.fetch-deps --no-out-link) >&2
+    fi
+  )
 }
 
 while [ $# -gt 0 ]; do
-    channel="$1"
-    shift
+  channel="$1"
+  shift
 
-    major="${channel%.*}"
+  major="${channel%.*}"
 
-    if [[ $major -lt 8 ]]; then
-        >&2 echo "dotnet $major has no vmr"
-        continue
-    fi
+  if [[ $major -lt 8 ]]; then
+    >&2 echo "dotnet $major has no vmr"
+    continue
+  fi
 
-    curl -fsSL https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/"$channel"/releases.json |
-        jq -r '.releases[0].sdks.[] | .version' | {
-        while read sdk; do
-            if [[ $major -lt 10 && $sdk != *.*.1* ]]; then
-                >&2 echo "sdk $sdk has no vmr"
-                continue
-            fi
+  curl -fsSL https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/"$channel"/releases.json |
+    jq -r '.releases[0].sdks.[] | .version' | {
+    while read sdk; do
+      if [[ $major -lt 10 && $sdk != *.*.1* ]]; then
+        >&2 echo "sdk $sdk has no vmr"
+        continue
+      fi
 
-            updateSdk v"$sdk"
-        done
-    }
+      updateSdk v"$sdk"
+    done
+  }
 done
