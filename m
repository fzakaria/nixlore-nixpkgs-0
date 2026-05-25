From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: support local nixpkgs deps and security overrides via mitm-cache
Date: Mon, 25 May 2026 07:56:23 +0000
Message-ID: <523913.patch.569930541f3c@nixpkgs.nixlore.dev>
In-Reply-To: <523913@nixpkgs.nixlore.dev>
References: <523913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523913/commits/569930541f3c3619cfa4c462e7857e4a60da4a0b
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6
---
 pkgs/by-name/mi/mitm-cache/fetch.nix          |  74 ++++++++++-
 .../tools/build-managers/gradle/default.nix   |   6 +-
 .../build-managers/gradle/fetch-deps.nix      |  52 ++++++++
 .../build-managers/gradle/local-deps.nix      | 115 ++++++++++++++++++
 .../gradle/security-overrides.nix             |  42 +++++++
 5 files changed, 287 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/gradle/local-deps.nix
 create mode 100644 pkgs/development/tools/build-managers/gradle/security-overrides.nix

diff --git a/pkgs/by-name/mi/mitm-cache/fetch.nix b/pkgs/by-name/mi/mitm-cache/fetch.nix
index 6917bbeb8ce2..f0c1e6a846ab 100644
--- a/pkgs/by-name/mi/mitm-cache/fetch.nix
+++ b/pkgs/by-name/mi/mitm-cache/fetch.nix
@@ -9,10 +9,78 @@
   name ? "deps",
   data,
   dontFixup ? true,
+  # Overrides: attrset keyed by "groupId:artifactId:version" ->
+  #   { "artifactId-version.jar" = originalDrv: replacementDrv; }
+  # Allows substituting fetched Maven artifacts with local nixpkgs derivations.
+  # Build this with gradle.mkGradleLocalOverrides or gradle.mkVersionChainUpgrade.
+  overrides ? { },
   ...
 }@attrs:
 
 let
+  # Known Maven repository URL prefixes for GAV coordinate extraction.
+  mavenRepoPrefixes = [
+    "https://repo.maven.apache.org/maven2/"
+    "https://repo1.maven.org/maven2/"
+    "https://plugins.gradle.org/m2/"
+    "https://jcenter.bintray.com/"
+    "https://dl.google.com/dl/android/maven2/"
+    "https://maven.google.com/"
+    "https://oss.sonatype.org/content/repositories/releases/"
+    "https://s01.oss.sonatype.org/content/repositories/releases/"
+    "https://jitpack.io/"
+    "https://repo.clojars.org/"
+  ];
+
+  # Extract "groupId:artifactId:version" from a Maven artifact URL, or null if
+  # the URL is not from a recognized Maven repository.
+  mavenUrlToGav =
+    url:
+    let
+      prefix = lib.findFirst (p: lib.hasPrefix p url) null mavenRepoPrefixes;
+    in
+    if prefix == null then
+      null
+    else
+      let
+        rel = lib.removePrefix prefix url;
+        parts = lib.splitString "/" rel;
+        n = builtins.length parts;
+      in
+      if n < 4 then
+        null
+      else
+        let
+          filename = builtins.elemAt parts (n - 1);
+          version = builtins.elemAt parts (n - 2);
+          artifactId = builtins.elemAt parts (n - 3);
+          groupParts = lib.take (n - 3) parts;
+          groupId = builtins.concatStringsSep "." groupParts;
+        in
+        if groupId == "" || artifactId == "" || version == "" then
+          null
+        else if !lib.hasPrefix "${artifactId}-${version}" filename then
+          null
+        else
+          "${groupId}:${artifactId}:${version}";
+
+  hasOverrides = overrides != { };
+
+  # Return the override for this URL if one exists, otherwise return the
+  # original binary unchanged. Only applied to `hash` entries (downloaded files).
+  doOverride =
+    binary: url:
+    if !hasOverrides then
+      binary
+    else
+      let
+        gav = mavenUrlToGav url;
+        # Attribute lookup requires a string key; guard against non-Maven URLs.
+        gavOverrides = if gav != null then overrides.${gav} or { } else { };
+        filename = baseNameOf url;
+      in
+      if gavOverrides ? ${filename} then gavOverrides.${filename} binary else binary;
+
   data' = removeAttrs (if builtins.isPath data then lib.importJSON data else data) [
     "!version"
   ];
@@ -28,6 +96,7 @@ let
       )
     else
       builtins.replaceStrings [ "://" ] [ "/" ] url;
+
   code = ''
     mkdir -p "$out"
     cd "$out"
@@ -40,7 +109,8 @@ let
         val = info.${key};
         path = urlToPath url;
         name = baseNameOf path;
-        source =
+        isHash = key == "hash";
+        source0 =
           {
             redirect = "$out/${urlToPath val}";
             hash = fetchurl {
@@ -50,6 +120,7 @@ let
             text = writeText name val;
           }
           .${key} or (throw "Unknown key: ${url}");
+        source = if isHash then doOverride source0 url else source0;
       in
       ''
         mkdir -p "${dirOf path}"
@@ -62,6 +133,7 @@ runCommand name (
   removeAttrs attrs [
     "name"
     "data"
+    "overrides"
   ]
   // {
     passthru = (attrs.passthru or { }) // {
diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 935aa1915007..bf3795894126 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -22,6 +22,7 @@ let
     }@args:
     let
       gradle = gradle-unwrapped.override args;
+      localDepsLib = callPackage ./local-deps.nix { };
     in
     symlinkJoin {
       pname = "gradle";
@@ -44,7 +45,10 @@ let
       ];
 
       passthru = {
-        fetchDeps = callPackage ./fetch-deps.nix { inherit mitm-cache; };
+        fetchDeps = callPackage ./fetch-deps.nix { inherit mitm-cache localDepsLib; };
+        # Build an overrides attrset from nixpkgs derivations for use with
+        # the `localDeps` or `overrides` parameter of fetchDeps.
+        inherit (localDepsLib) mkGradleLocalOverrides mkVersionChainUpgrade;
         inherit (gradle) jdk;
         unwrapped = gradle;
         tests = {
diff --git a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
index 36c5124f3a8a..cd1598ab2c7a 100644
--- a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
@@ -1,13 +1,19 @@
 {
   mitm-cache,
+  localDepsLib,
   lib,
   pkgs,
   stdenv,
   callPackage,
+  fetchurl,
+  writeText,
 }:
 
 let
   getPkg = attrPath: lib.getAttrFromPath (lib.splitString "." (toString attrPath)) pkgs;
+  securityOverrides = callPackage ./security-overrides.nix {
+    inherit (localDepsLib) mkVersionChainUpgrade;
+  };
 in
 # the derivation to fetch/update deps for
 {
@@ -19,6 +25,15 @@ in
   bwrapFlags ? "--ro-bind \"$PWD\" \"$PWD\"",
   # deps path (relative to the package directory, or absolute)
   data,
+  # List of nixpkgs-backed Maven artifact specs. Each element is an attrset
+  # accepted by gradle.mkGradleLocalOverrides:
+  #   { drv, groupId, artifactId, version, jarPath?, pom? }
+  # The MITM proxy will serve the nixpkgs derivation instead of the fetched
+  # artifact for every matching (groupId, artifactId, version) triple.
+  localDeps ? [ ],
+  # Additional raw overrides attrset (merged after localDeps and security
+  # overrides; highest priority). Keyed by "groupId:artifactId:version".
+  overrides ? { },
   # redirect stdout to stderr to allow the update script to be used with update script combinators
   silent ? true,
   useBwrap ? stdenv.hostPlatform.isLinux,
@@ -255,12 +270,49 @@ let
       };
 
   finalData = visitAttrs { } [ ] data';
+
+  # Validate that every localDeps entry's GAV appears in deps.json, so typos
+  # are caught at eval time rather than silently ignored at build time.
+  checkLocalDeps =
+    let
+      gavToUrlFragment =
+        groupId: artifactId: version:
+        let
+          groupPath = builtins.replaceStrings [ "." ] [ "/" ] groupId;
+        in
+        "${groupPath}/${artifactId}/${version}/${artifactId}-${version}";
+      entryInData =
+        {
+          groupId,
+          artifactId,
+          version,
+          ...
+        }:
+        let
+          fragment = gavToUrlFragment groupId artifactId version;
+        in
+        if builtins.any (url: lib.hasInfix fragment url) (builtins.attrNames finalData) then
+          true
+        else
+          throw "gradle.fetchDeps: localDeps entry ${groupId}:${artifactId}:${version} not found in deps.json. Check spelling and verify the artifact was fetched by Gradle.";
+    in
+    builtins.all entryInData localDeps;
+
+  # Merge priority (highest last): security upgrades < localDeps < caller overrides.
+  allOverrides =
+    assert checkLocalDeps;
+    lib.foldl' lib.recursiveUpdate { } [
+      securityOverrides
+      (localDepsLib.mkGradleLocalOverrides localDeps)
+      overrides
+    ];
 in
 mitm-cache.fetch {
   name = "${pkg.pname or pkg.name}-deps";
   data = finalData // {
     "!version" = 1;
   };
+  overrides = allOverrides;
   passthru = lib.optionalAttrs (!builtins.isAttrs data) {
     updateScript = callPackage ./update-deps.nix { } {
       inherit
diff --git a/pkgs/development/tools/build-managers/gradle/local-deps.nix b/pkgs/development/tools/build-managers/gradle/local-deps.nix
new file mode 100644
index 000000000000..0ad5190764cd
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gradle/local-deps.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  writeText,
+}:
+
+let
+  minimalPom =
+    {
+      groupId,
+      artifactId,
+      version,
+    }:
+    ''
+      <?xml version="1.0" encoding="UTF-8"?>
+      <project>
+        <modelVersion>4.0.0</modelVersion>
+        <groupId>${groupId}</groupId>
+        <artifactId>${artifactId}</artifactId>
+        <version>${version}</version>
+        <packaging>jar</packaging>
+      </project>
+    '';
+
+  # Shared builder: produce a single GAV override entry given resolved inputs.
+  mkEntry =
+    {
+      groupId,
+      artifactId,
+      version,
+      jarSource,
+      pom ? null,
+    }:
+    let
+      base = "${artifactId}-${version}";
+      pomDrv = writeText "${base}.pom" (
+        if pom != null then pom else minimalPom { inherit groupId artifactId version; }
+      );
+    in
+    {
+      "${groupId}:${artifactId}:${version}" = {
+        "${base}.jar" = _: jarSource;
+        "${base}.pom" = _: pomDrv;
+      };
+    };
+
+  mkArtifactEntry =
+    {
+      # nixpkgs derivation providing the JAR.
+      drv,
+      groupId,
+      artifactId,
+      version,
+      # Subpath within drv to the JAR file (e.g. "share/java/foo-1.0.jar").
+      # If null, drv itself is treated as the JAR (only correct when drv is a
+      # single-file fetchurl result).
+      jarPath ? null,
+      # Full POM XML string. If null a minimal four-field POM is generated,
+      # which is sufficient for Gradle's offline resolver.
+      pom ? null,
+    }:
+    mkEntry {
+      inherit
+        groupId
+        artifactId
+        version
+        pom
+        ;
+      jarSource = if jarPath != null then "${drv}/${jarPath}" else "${drv}";
+    };
+
+in
+{
+  # Build an overrides attrset from a list of nixpkgs-backed artifact specs.
+  # Each spec is an attrset with: drv, groupId, artifactId, version, jarPath?, pom?
+  mkGradleLocalOverrides = artifacts: lib.mergeAttrsList (map mkArtifactEntry artifacts);
+
+  # Build override entries that transparently redirect requests for old
+  # (potentially vulnerable) artifact versions to a safe replacement.
+  # The MITM proxy will serve `jar` whenever Gradle requests any of the
+  # `oldVersions`, without any changes to the package's deps.json.
+  #
+  # Example:
+  #   gradle.mkVersionChainUpgrade {
+  #     groupId    = "commons-codec";
+  #     artifactId = "commons-codec";
+  #     oldVersions = [ "1.0" "1.1" "1.2" "1.3" "1.4" "1.5" "1.6"
+  #                     "1.7" "1.8" "1.9" "1.10" "1.11" "1.12" ];
+  #     jar = fetchurl {
+  #       url  = "https://repo.maven.apache.org/maven2/commons-codec/commons-codec/1.13/commons-codec-1.13.jar";
+  #       hash = "sha256-...";
+  #     };
+  #   }
+  mkVersionChainUpgrade =
+    {
+      groupId,
+      artifactId,
+      oldVersions,
+      # Derivation or store path of the replacement JAR.
+      jar,
+      # Optional full POM XML for the replacement. If null a minimal POM is
+      # generated bearing the *old* version coordinate so Gradle's resolver
+      # does not notice the substitution.
+      pom ? null,
+    }:
+    lib.mergeAttrsList (
+      map (
+        oldVer:
+        mkEntry {
+          inherit groupId artifactId pom;
+          version = oldVer;
+          jarSource = jar;
+        }
+      ) oldVersions
+    );
+}
diff --git a/pkgs/development/tools/build-managers/gradle/security-overrides.nix b/pkgs/development/tools/build-managers/gradle/security-overrides.nix
new file mode 100644
index 000000000000..ddb3682c7004
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gradle/security-overrides.nix
@@ -0,0 +1,42 @@
+# Transparent security upgrades for known-vulnerable Maven artifact versions.
+#
+# Every entry here is merged into the overrides passed to mitm-cache.fetch for
+# ALL Gradle builds that use gradle.fetchDeps. When Gradle requests a listed
+# vulnerable version the MITM proxy silently serves the patched jar instead,
+# with no changes required to the consuming package.
+#
+# HOW TO ADD AN ENTRY
+# -------------------
+# Use mkVersionChainUpgrade (re-exported as gradle.mkVersionChainUpgrade):
+#
+#   (mkVersionChainUpgrade {
+#     groupId     = "commons-codec";
+#     artifactId  = "commons-codec";
+#     oldVersions = [ "1.0" "1.1" "1.2" "1.3" "1.4" "1.5" "1.6"
+#                     "1.7" "1.8" "1.9" "1.10" "1.11" "1.12" ];
+#     jar = fetchurl {
+#       url  = "https://repo.maven.apache.org/maven2/commons-codec/commons-codec/1.13/commons-codec-1.13.jar";
+#       hash = "sha256-<run: nix-prefetch-url --type sha256 <url>>";
+#     };
+#   })
+#
+# Add the entry to the list below and open a PR that includes:
+#   - the CVE / advisory reference
+#   - the first safe version
+#   - the hash of the replacement jar (verified with nix-prefetch-url)
+#
+# KNOWN CANDIDATES (hashes still need to be pinned before adding)
+# ---------------------------------------------------------------
+#   commons-codec < 1.13      WS-2019-0379
+#   gson < 2.8.9              CVE-2022-25647  (com.google.code.gson:gson)
+#   slf4j-api 1.x < 1.7.36   several low-severity issues
+#
+{
+  lib,
+  fetchurl,
+  mkVersionChainUpgrade,
+}:
+
+lib.mergeAttrsList [
+  # Add entries here, one mkVersionChainUpgrade call per vulnerable artifact.
+]
