From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: add update script for r-ryantm
Date: Sat, 03 Jan 2026 19:29:42 +0000
Message-ID: <475512.c3707298617@nixpkgs.nixlore.dev>
In-Reply-To: <475512@nixpkgs.nixlore.dev>
References: <475512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475512#issuecomment-3707298617
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested the update script with `nix-shell maintainers/scripts/update.nix --argstr path ieda` and it works well.

But maybe we can leverage `${common-updater-scripts}/bin/update-source-version` to reduce the complexity of the update script?

Something like this:
```diff
diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
index 0de2fb833022..f7b8a311c65f 100644
--- a/pkgs/by-name/ie/ieda/package.nix
+++ b/pkgs/by-name/ie/ieda/package.nix
@@ -24,11 +24,13 @@
   pkg-config,
   curl,
   onetbb,
+  writeShellScript,
+  common-updater-scripts,
 }:
 let
   rootSrc = stdenv.mkDerivation {
     pname = "iEDA-src";
-    version = "2025-12-16";
+    version = "0.1.0-unstable-2025-12-23";
     src = fetchgit {
       url = "https://gitee.com/oscc-project/iEDA";
       rev = "b73be0f1909294b56b2dbb27dba04b6cd9e0070d";
@@ -57,7 +59,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "iEDA";
-  version = "0.1.0-unstable-${rootSrc.version}";
+  version = rootSrc.version;
 
   src = rootSrc;
 
@@ -126,7 +128,19 @@ stdenv.mkDerivation {
 
   enableParallelBuild = true;
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = writeShellScript "ieda-updater" ''
+    oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion ieda" | tr -d '"')"
+    latestCommit="$(curl -s https://gitee.com/api/v5/repos/oscc-project/iEDA/commits?sha=master | jq -r '.[0].sha')"
+    commitDate="$(curl -s https://gitee.com/api/v5/repos/oscc-project/iEDA/commits/"$latestCommit" | jq -r '.commit.committer.date[:10]')"
+    latestReleaseTag="$(curl -s https://gitee.com/api/v5/repos/oscc-project/iEDA/releases/latest | jq -r '.tag_name | ltrimstr("v")')"
+    newVersion="$latestReleaseTag-unstable-$commitDate"
+
+    ${common-updater-scripts}/bin/update-source-version \
+        "$UPDATE_NIX_ATTR_PATH" \
+        "$newVersion" \
+        --rev="$latestCommit" \
+        --source-key="src.src"
+  '';
 
   meta = {
     description = "Open-source EDA infracstructure and tools from Netlist to GDS for ASIC design";
```
