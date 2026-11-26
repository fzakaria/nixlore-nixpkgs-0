From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cleanuparr: 2.11.1 -> 2.11.2
Date: Thu, 26 Nov 2026 12:33:29 +0000
Message-ID: <593597.patch.db2f2dd27a1a@nixpkgs.nixlore.dev>
In-Reply-To: <593597@nixpkgs.nixlore.dev>
References: <593597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593597/commits/db2f2dd27a1a4d263c699838d5a3bbca85176e8d
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cl/cleanuparr/cleanuparr-deps.json        | 34 +++++++++++---
 pkgs/by-name/cl/cleanuparr/package.nix        | 15 ++-----
 .../qbittorrent-net-client-deps.json          |  7 ---
 .../cl/cleanuparr/qbittorrent-net-client.nix  | 40 -----------------
 .../cleanuparr/transmission-api-rpc-deps.json |  7 ---
 .../cl/cleanuparr/transmission-api-rpc.nix    | 44 -------------------
 pkgs/by-name/cl/cleanuparr/update-script.sh   | 38 ----------------
 7 files changed, 31 insertions(+), 154 deletions(-)
 delete mode 100644 pkgs/by-name/cl/cleanuparr/qbittorrent-net-client-deps.json
 delete mode 100644 pkgs/by-name/cl/cleanuparr/qbittorrent-net-client.nix
 delete mode 100644 pkgs/by-name/cl/cleanuparr/transmission-api-rpc-deps.json
 delete mode 100644 pkgs/by-name/cl/cleanuparr/transmission-api-rpc.nix
 delete mode 100755 pkgs/by-name/cl/cleanuparr/update-script.sh

diff --git a/pkgs/by-name/cl/cleanuparr/cleanuparr-deps.json b/pkgs/by-name/cl/cleanuparr/cleanuparr-deps.json
index 1cd88c7f719a..9d4af7e92157 100644
--- a/pkgs/by-name/cl/cleanuparr/cleanuparr-deps.json
+++ b/pkgs/by-name/cl/cleanuparr/cleanuparr-deps.json
@@ -19,6 +19,11 @@
     "version": "2.14.1",
     "hash": "sha256-EXvojddPu+9JKgOG9NSQgUTfWq1RpOYw7adxDPKDJ6o="
   },
+  {
+    "pname": "JetBrains.Annotations",
+    "version": "2026.2.0",
+    "hash": "sha256-409CskrdaICXUplGs9sNplfTJfYElllVwIQwoDWfdmk="
+  },
   {
     "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
     "version": "10.0.1",
@@ -524,21 +529,41 @@
     "version": "2.1.11",
     "hash": "sha256-kWRapMTVEfcc0DxnI9Ai1+RwAAcR2+HUu+WF+OeLJCs="
   },
+  {
+    "pname": "SQLitePCLRaw.bundle_e_sqlite3",
+    "version": "2.1.14",
+    "hash": "sha256-aLLoBio4O9zooLzKyH0ZST0nl/1fjSdFtGRkS7wHajs="
+  },
   {
     "pname": "SQLitePCLRaw.core",
     "version": "2.1.11",
     "hash": "sha256-s/fxEoYlNf9c2C4HZueMzPCBvpiViDVlSpg7epB0GXY="
   },
+  {
+    "pname": "SQLitePCLRaw.core",
+    "version": "2.1.14",
+    "hash": "sha256-aZ2JmhKVH4p5DP+M/QO8S7TKW4sGn4+jyh6NalwZNgs="
+  },
   {
     "pname": "SQLitePCLRaw.lib.e_sqlite3",
     "version": "2.1.11",
     "hash": "sha256-ZmffbHNgnLUdsPbikilEAihxXl1MedIBQ1Xzt9226Bw="
   },
+  {
+    "pname": "SQLitePCLRaw.lib.e_sqlite3",
+    "version": "2.1.14",
+    "hash": "sha256-t+nhjfcsgS3yxHabaraF3gRH+AgPOcWiirERRdeaNvA="
+  },
   {
     "pname": "SQLitePCLRaw.provider.e_sqlite3",
     "version": "2.1.11",
     "hash": "sha256-LdfV325AmYgBOwmwP7MNZxMJZkNO6bwrHvB6C5SyItA="
   },
+  {
+    "pname": "SQLitePCLRaw.provider.e_sqlite3",
+    "version": "2.1.14",
+    "hash": "sha256-2HDfVGaWo3IzDVkuRi+kjYHczSG6OCd0lREpBfIUeGk="
+  },
   {
     "pname": "System.CodeDom",
     "version": "6.0.0",
@@ -621,13 +646,8 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "7.0.2",
-    "hash": "sha256-qS5Z/Yo8J+f3ExVX5Qkcpj1Z57oUZqz5rWa1h5bVpl8="
-  },
-  {
-    "pname": "System.Security.Cryptography.Pkcs",
-    "version": "9.0.0",
-    "hash": "sha256-AjG14mGeSc2Ka4QSelGBM1LrGBW3VJX60lnihKyJjGY="
+    "version": "10.0.15",
+    "hash": "sha256-ctNJYS2jnSHuLuRd+89Fx9gJCMz6vVtk2lumHHG0amA="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
index c9acc75e0cc8..6f475620a53a 100644
--- a/pkgs/by-name/cl/cleanuparr/package.nix
+++ b/pkgs/by-name/cl/cleanuparr/package.nix
@@ -6,14 +6,14 @@
   nodejs_26,
   npmHooks,
   fetchNpmDeps,
-  callPackage,
+  nix-update-script,
   dart-sass,
   makeWrapper,
   gcc,
 }:
 buildDotnetModule (finalAttrs: {
   pname = "cleanuparr";
-  version = "2.11.1";
+  version = "2.11.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ buildDotnetModule (finalAttrs: {
     owner = "Cleanuparr";
     repo = "Cleanuparr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n0QuwQBPtuDbp+SCfpgv5p38FXDTi2gMCdzjyA0V/Ao=";
+    hash = "sha256-KMa8ePF682GnXRLuTL9SXYjLJDz14v5Geglk1vFL6vw=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
@@ -34,11 +34,6 @@ buildDotnetModule (finalAttrs: {
 
   nugetDeps = ./cleanuparr-deps.json;
 
-  projectReferences = [
-    finalAttrs.passthru.transmission-api-rpc
-    finalAttrs.passthru.qbittorrent-net-client
-  ];
-
   nativeBuildInputs = [
     nodejs_26
     nodejs_26.python
@@ -75,9 +70,7 @@ buildDotnetModule (finalAttrs: {
   '';
 
   passthru = {
-    transmission-api-rpc = callPackage ./transmission-api-rpc.nix { };
-    qbittorrent-net-client = callPackage ./qbittorrent-net-client.nix { };
-    updateScript = ./update-script.sh;
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/cl/cleanuparr/qbittorrent-net-client-deps.json b/pkgs/by-name/cl/cleanuparr/qbittorrent-net-client-deps.json
deleted file mode 100644
index 9970522f282a..000000000000
--- a/pkgs/by-name/cl/cleanuparr/qbittorrent-net-client-deps.json
+++ /dev/null
@@ -1,7 +0,0 @@
-[
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
-  }
-]
diff --git a/pkgs/by-name/cl/cleanuparr/qbittorrent-net-client.nix b/pkgs/by-name/cl/cleanuparr/qbittorrent-net-client.nix
deleted file mode 100644
index c30095acae2d..000000000000
--- a/pkgs/by-name/cl/cleanuparr/qbittorrent-net-client.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildDotnetModule,
-  fetchFromGitHub,
-  dotnetCorePackages,
-}:
-buildDotnetModule (finalAttrs: {
-  pname = "qbittorrent-net-client";
-  version = "1.0.3";
-
-  src = fetchFromGitHub {
-    owner = "Cleanuparr";
-    repo = "qbittorrent-net-client";
-    rev = "b36a3ca40c83776f9f1b86a56e46ae718e2cf96f";
-    hash = "sha256-33M+j8Phukwa5R7zo5Nuc/rSb2Dv2JYfTcXZMkFu7jw=";
-  };
-
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
-
-  projectFile = "src/QBittorrent.Client/QBittorrent.Client.csproj";
-
-  nugetDeps = ./qbittorrent-net-client-deps.json;
-
-  postPatch = ''
-    substituteInPlace src/QBittorrent.Client/QBittorrent.Client.csproj \
-      --replace-fail '<TargetFramework>netstandard2.1</TargetFramework>' \
-                     '<TargetFramework>net10.0</TargetFramework>'
-  '';
-
-  dontPublish = true;
-  packNupkg = true;
-
-  meta = {
-    description = "qBittorrent remote API client library (Cleanuparr fork), packed for use as a local NuGet dependency";
-    homepage = "https://github.com/Cleanuparr/qbittorrent-net-client";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/by-name/cl/cleanuparr/transmission-api-rpc-deps.json b/pkgs/by-name/cl/cleanuparr/transmission-api-rpc-deps.json
deleted file mode 100644
index 9970522f282a..000000000000
--- a/pkgs/by-name/cl/cleanuparr/transmission-api-rpc-deps.json
+++ /dev/null
@@ -1,7 +0,0 @@
-[
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
-  }
-]
diff --git a/pkgs/by-name/cl/cleanuparr/transmission-api-rpc.nix b/pkgs/by-name/cl/cleanuparr/transmission-api-rpc.nix
deleted file mode 100644
index 1fde864a3429..000000000000
--- a/pkgs/by-name/cl/cleanuparr/transmission-api-rpc.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildDotnetModule,
-  fetchFromGitHub,
-  dotnetCorePackages,
-}:
-buildDotnetModule (finalAttrs: {
-  pname = "transmission-api-rpc";
-  # Upstream doesn't tag releases; this matches the AssemblyName/Version pinned in the fork's own csproj (and what Cleanuparr's PackageReference expects).
-  version = "1.0.3";
-
-  src = fetchFromGitHub {
-    owner = "Cleanuparr";
-    repo = "Transmission.API.RPC";
-    rev = "1d2548c3c888a2d8b0a2bf4fbefe2f91e981e263";
-    hash = "sha256-JFmTyRzHN3fDdZOoeFz89fk7kroT33tceoUpVBoWS5g=";
-  };
-
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
-
-  projectFile = "Transmission.API.RPC/Transmission.API.RPC.csproj";
-
-  nugetDeps = ./transmission-api-rpc-deps.json;
-
-  postPatch = ''
-    # Bump the netstandard2.1 TFM to net10.0 and drop the System.* meta-packages that conflict with it.
-    substituteInPlace Transmission.API.RPC/Transmission.API.RPC.csproj \
-      --replace-fail '<TargetFramework>netstandard2.1</TargetFramework>' \
-                     '<TargetFramework>net10.0</TargetFramework>' \
-      --replace-fail '<PackageReference Include="System.Net.Http" Version="4.3.4" />' "" \
-      --replace-fail '<PackageReference Include="System.Net.Requests" Version="4.3.0" />' ""
-  '';
-
-  dontPublish = true;
-  packNupkg = true;
-
-  meta = {
-    description = "Transmission RPC client library (Cleanuparr fork), packed for use as a local NuGet dependency";
-    homepage = "https://github.com/Cleanuparr/Transmission.API.RPC";
-    license = lib.licenses.unfree;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/by-name/cl/cleanuparr/update-script.sh b/pkgs/by-name/cl/cleanuparr/update-script.sh
deleted file mode 100755
index 38cfd2a6131d..000000000000
--- a/pkgs/by-name/cl/cleanuparr/update-script.sh
+++ /dev/null
@@ -1,38 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash cacert curl jq gnused git common-updater-scripts nix-update
-# shellcheck shell=bash
-
-# The Cleanuparr forks of the qBittorrent/Transmission clients are untagged. Their `version` must equal the PackageReference version in Cleanuparr's csproj (it becomes the nupkg version via -p:Version), while `rev` tracks the fork's default branch. Forks are updated first so the main package's fetch-deps can restore against the new local nupkgs.
-
-set -euo pipefail
-
-attr=${UPDATE_NIX_ATTR_PATH:?run via maintainers/scripts/update.nix}
-
-tag=$(curl -sfL ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} \
-  https://api.github.com/repos/Cleanuparr/Cleanuparr/releases/latest | jq -r .tag_name)
-[[ -n "$tag" && "$tag" != null ]] || { echo "failed to fetch latest Cleanuparr tag" >&2; exit 1; }
-
-csproj=$(curl -sfL "https://raw.githubusercontent.com/Cleanuparr/Cleanuparr/$tag/code/backend/Cleanuparr.Infrastructure/Cleanuparr.Infrastructure.csproj")
-
-update_fork() { # passthru-attr packageId repo
-  local sub=$1 pkgId=$2 repo=$3 ver rev
-  ver=$(sed -nE "s/.*Include=\"${pkgId//./\\.}\" Version=\"([^\"]+)\".*/\1/p" <<<"$csproj")
-  [[ -n "$ver" ]] || { echo "no $pkgId PackageReference found in Cleanuparr $tag" >&2; exit 1; }
-  rev=$(git ls-remote "https://github.com/Cleanuparr/$repo" HEAD | cut -f1)
-
-  if [[ "$ver" == "$(nix-instantiate --eval --raw -A "$attr.$sub.version")" &&
-        "$rev" == "$(nix-instantiate --eval --raw -A "$attr.$sub.src.rev")" ]]; then
-    echo "$attr.$sub is up to date ($ver @ $rev)"
-    return
-  fi
-
-  update-source-version "$attr.$sub" "$ver" --rev="$rev" --ignore-same-version
-  "$(nix-build -A "$attr.$sub.fetch-deps" --no-out-link)"
-}
-
-update_fork qbittorrent-net-client FLM.QBittorrent qbittorrent-net-client
-update_fork transmission-api-rpc FLM.Transmission Transmission.API.RPC
-
-# Updates src, npmDeps hash and cleanuparr-deps.json.
-nix-update "$attr" --version="${tag#v}"
-
