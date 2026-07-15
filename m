From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rust/import-cargo-lock: inherit functions
Date: Wed, 15 Jul 2026 01:49:05 +0000
Message-ID: <542030.patch.befbd52e44d7@nixpkgs.nixlore.dev>
In-Reply-To: <542030@nixpkgs.nixlore.dev>
References: <542030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542030/commits/befbd52e44d7220b15b1df7b7a6e5c046a88069b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/import-cargo-lock.nix | 64 ++++++++++++-------
 1 file changed, 40 insertions(+), 24 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index d75815c9c006..703ab54fdeb3 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -8,7 +8,25 @@
   cargo,
   jq,
 }:
-
+let
+  inherit (lib)
+    attrNames
+    deepSeq
+    elemAt
+    escapeShellArg
+    filter
+    getExe
+    hasAttr
+    hasPrefix
+    listToAttrs
+    mapAttrs'
+    match
+    optionalAttrs
+    optionalString
+    readFile
+    removePrefix
+    ;
+in
 {
   # Cargo lock file
   lockFile ? null,
@@ -41,21 +59,21 @@ let
   parseGit =
     src:
     let
-      parts = builtins.match ''git\+([^?]+)(\?(rev|tag|branch)=(.*))?#(.*)'' src;
-      type = builtins.elemAt parts 2; # rev, tag or branch
-      value = builtins.elemAt parts 3;
+      parts = match ''git\+([^?]+)(\?(rev|tag|branch)=(.*))?#(.*)'' src;
+      type = elemAt parts 2; # rev, tag or branch
+      value = elemAt parts 3;
     in
     if parts == null then
       null
     else
       {
-        url = builtins.elemAt parts 0;
-        sha = builtins.elemAt parts 4;
+        url = elemAt parts 0;
+        sha = elemAt parts 4;
       }
-      // lib.optionalAttrs (type != null) { inherit type value; };
+      // optionalAttrs (type != null) { inherit type value; };
 
   # shadows args.lockFileContents
-  lockFileContents = if lockFile != null then builtins.readFile lockFile else args.lockFileContents;
+  lockFileContents = if lockFile != null then readFile lockFile else args.lockFileContents;
 
   parsedLockFile = fromTOML lockFileContents;
 
@@ -68,19 +86,17 @@ let
   # There is no source attribute for the source package itself. But
   # since we do not want to vendor the source package anyway, we can
   # safely skip it.
-  depPackages = builtins.filter (p: p ? "source") packages;
+  depPackages = filter (p: p ? "source") packages;
 
   # Create dependent crates from packages.
   #
   # Force evaluation of the git SHA -> hash mapping, so that an error is
   # thrown if there are stale hashes. We cannot rely on gitShaOutputHash
   # being evaluated otherwise, since there could be no git dependencies.
-  depCrates = builtins.deepSeq gitShaOutputHash (map mkCrate depPackages);
+  depCrates = deepSeq gitShaOutputHash (map mkCrate depPackages);
 
   # Map package name + version to git commit SHA for packages with a git source.
-  namesGitShas = builtins.listToAttrs (
-    map nameGitSha (builtins.filter (pkg: lib.hasPrefix "git+" pkg.source) depPackages)
-  );
+  namesGitShas = listToAttrs (map nameGitSha (filter (pkg: hasPrefix "git+" pkg.source) depPackages));
 
   nameGitSha =
     pkg:
@@ -100,7 +116,7 @@ let
   # workspace). By using the git commit SHA as a universal identifier,
   # the user does not have to specify the output hash for every package
   # individually.
-  gitShaOutputHash = lib.mapAttrs' (
+  gitShaOutputHash = mapAttrs' (
     nameVer: hash:
     let
       unusedHash = throw "A hash was specified for ${nameVer}, but there is no corresponding git dependency.";
@@ -149,18 +165,18 @@ let
       "E501"
       "W503"
     ];
-  } (builtins.readFile ./replace-workspace-values.py);
+  } (readFile ./replace-workspace-values.py);
 
   # Fetch and unpack a crate.
   mkCrate =
     pkg:
     let
       gitParts = parseGit pkg.source;
-      registryIndexUrl = lib.removePrefix "registry+" pkg.source;
+      registryIndexUrl = removePrefix "registry+" pkg.source;
     in
     if
-      (lib.hasPrefix "registry+" pkg.source || lib.hasPrefix "sparse+" pkg.source)
-      && builtins.hasAttr registryIndexUrl registries
+      (hasPrefix "registry+" pkg.source || hasPrefix "sparse+" pkg.source)
+      && hasAttr registryIndexUrl registries
     then
       let
         crateTarball = fetchCrate pkg registries.${registryIndexUrl};
@@ -245,12 +261,12 @@ let
         # Cargo is happy with empty metadata.
         printf '{"files":{},"package":null}' > "$out/.cargo-checksum.json"
 
-        ${lib.optionalString (gitParts ? type) ''
-          gitPartsValue=${lib.escapeShellArg gitParts.value}
+        ${optionalString (gitParts ? type) ''
+          gitPartsValue=${escapeShellArg gitParts.value}
           # starting with lockfile version v4 the git source url contains encoded query parameters
           # our regex parser does not know how to unescape them to get the actual value, so we do it here
-          ${lib.optionalString (lockFileVersion >= 4) ''
-            gitPartsValue=$(${lib.getExe python3Packages.python} -c "import sys, urllib.parse; print(urllib.parse.unquote(sys.argv[1]))" "$gitPartsValue")
+          ${optionalString (lockFileVersion >= 4) ''
+            gitPartsValue=$(${getExe python3Packages.python} -c "import sys, urllib.parse; print(urllib.parse.unquote(sys.argv[1]))" "$gitPartsValue")
           ''}
         ''}
 
@@ -258,7 +274,7 @@ let
         cat > $out/.cargo-config <<EOF
         [source."${pkg.source}"]
         git = "${gitParts.url}"
-        ${lib.optionalString (gitParts ? type) "${gitParts.type} = \"$gitPartsValue\""}
+        ${optionalString (gitParts ? type) "${gitParts.type} = \"$gitPartsValue\""}
         replace-with = "vendored-sources"
         EOF
       ''
@@ -306,7 +322,7 @@ let
 
             declare -A keysSeen
 
-            for registry in ${toString (builtins.attrNames extraRegistries)}; do
+            for registry in ${toString (attrNames extraRegistries)}; do
               cat >> $out/.cargo/config.toml <<EOF
 
         [source."$registry"]
