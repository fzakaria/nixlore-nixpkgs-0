From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Tue, 02 Jun 2026 09:07:04 +0000
Message-ID: <527061.patch.611036ab363e@nixpkgs.nixlore.dev>
In-Reply-To: <527061@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061/commits/611036ab363e20a1e8f590075eac822453234e78
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildMavenPackage captures a package's Maven dependencies in a
fixed-output derivation. That FOD also ends up containing the core
plugin versions that Maven binds implicitly when a project does not pin
them. Because a FOD's store path depends only on mvnHash, bumping Maven
reuses the old repository, but the new Maven then requests newer
implicit plugin versions that are absent from it, so the offline build
fails to resolve them.

Capture the implicitly bound plugins once per Maven version in a
separate derivation (default-plugins.nix), exposed as
maven.defaultPluginsRepo, and merge it into the build-time local
repository in the main build phase of buildMavenPackage. Because the
merge happens outside the FOD, a Maven upgrade no longer requires
recomputing every package's mvnHash; only the single defaultPluginsRepo
hash changes. That hash lives in default-plugins.nix (as outputHash) so
that package.nix keeps a single src hash, which the update bot's generic
rewriter requires.

The plugin coordinates are extracted from the Maven distribution itself
(the lifecycle bindings in maven-core and the super POM's
pluginManagement) by extract-default-plugins.py, so they always match
the packaged Maven version. The merge is enabled by default and can be
disabled with useDefaultMavenPlugins = false. The merge is guarded so
that a Maven without a defaultPluginsRepo (such as maven_4, or a custom
distribution built via overrideMavenAttrs) keeps working through the
shared builder.

Use nix-update-script as the updateScript, pointing nix-update at the
upstream GitHub tags (maven's mirror://apache src is not a version
source nix-update can derive a version from) restricted to the 3.x
series, and bump the defaultPluginsRepo hash in the same run via
--subpackage.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 doc/languages-frameworks/maven.section.md     | 22 ++++-
 pkgs/by-name/ma/maven/build-maven-package.nix | 23 +++++
 pkgs/by-name/ma/maven/default-plugins.nix     | 83 +++++++++++++++++++
 .../ma/maven/extract-default-plugins.py       | 77 +++++++++++++++++
 pkgs/by-name/ma/maven/package.nix             | 56 +++++++++++++
 5 files changed, 257 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ma/maven/default-plugins.nix
 create mode 100644 pkgs/by-name/ma/maven/extract-default-plugins.py

diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index e769b38ee744..37715fc2ac00 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -55,6 +55,8 @@ maven.buildMavenPackage (finalAttrs: {
 
 This package calls `maven.buildMavenPackage` to do its work. The primary difference from `stdenv.mkDerivation` is the `mvnHash` variable, which is a hash of all of the Maven dependencies.
 
+Whenever the set of dependencies changes (for example when bumping the package version, or adding or removing a dependency), `mvnHash` must be recomputed: set it to an empty string `""`, run the build, and copy the corrected hash from the resulting error message.
+
 ::: {.tip}
 After setting `maven.buildMavenPackage`, we then do standard Java `.jar` installation by saving the `.jar` to `$out/share/java` and then making a wrapper which allows executing that file; see [](#sec-language-java) for additional generic information about packaging Java applications.
 :::
@@ -145,13 +147,25 @@ maven.buildMavenPackage {
 
 ### Stable Maven plugins {#stable-maven-plugins}
 
-Maven defines default versions for its core plugins, e.g. `maven-compiler-plugin`. If your project does not override these versions, an upgrade of Maven will change the version of the used plugins, and therefore the derivation and hash.
+Maven binds default versions for its core plugins (e.g. `maven-compiler-plugin`, `maven-resources-plugin`) for projects that do not pin these versions themselves. These defaults are baked into each Maven release, so they change whenever Maven is upgraded.
+
+Historically this broke the offline build of any such project after a Maven upgrade: the `fetchedMavenDeps` [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary.html#gloss-fixed-output-derivation) still contained the plugin versions captured with the old Maven, while the new Maven requested newer ones that were not present, so resolution failed unless every affected `mvnHash` was recomputed.
+
+`buildMavenPackage` now handles this automatically. It merges the default plugins of the Maven version in use, exposed as `maven.defaultPluginsRepo`, into the local repository during the main build phase. Because this happens outside the fixed-output derivation, upgrading Maven no longer requires recomputing the `mvnHash` of projects that rely on these implicit plugin versions; only the single `maven.defaultPluginsRepo` hash is updated alongside the Maven version (handled by maven's update script).
 
-When `maven` is upgraded, `mvnHash` for the derivation must be updated as well: otherwise, the project will be built on the derivation of old plugins, and fail because the requested plugins are missing.
+If you need to opt out of this behaviour, set `useDefaultMavenPlugins = false`:
+
+```nix
+maven.buildMavenPackage {
+  useDefaultMavenPlugins = false;
+}
+```
 
-This clearly prevents automatic upgrades of Maven: a manual effort must be made throughout nixpkgs by any maintainer wishing to push the upgrades.
+::: {.warning}
+If you opt out of `useDefaultMavenPlugins` and do not explicitly pin your plugin versions, your package will again require manual effort (recomputing `mvnHash`) on every Maven upgrade. In the future we may mark such packages as broken.
+:::
 
-To make sure that your package does not add extra manual effort when upgrading Maven, explicitly define versions for all plugins. You can check if this is the case by adding the following plugin to your (parent) POM:
+Explicitly pinning plugin versions in your (parent) POM is still good practice, because it makes the build self-contained and independent of the packaged Maven version. You can enforce that every plugin has an explicit version by adding the following plugin to your (parent) POM:
 
 ```xml
 <plugin>
diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index eb14f9904eec..fa4de314cddd 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -34,6 +34,7 @@ let
       manualMvnArtifacts ? [ ],
       manualMvnSources ? [ ],
       mvnParameters ? "",
+      useDefaultMavenPlugins ? true,
       ...
     }@args:
 
@@ -43,6 +44,17 @@ let
     let
       mvnSkipTests = lib.optionalString (!doCheck) "-DskipTests";
 
+      # Path to this Maven version's implicit default plugins, or "" when it
+      # should not (or cannot) contribute any. Not every Maven exposes
+      # `defaultPluginsRepo` (e.g. maven_4, or a custom distribution built via
+      # `overrideMavenAttrs`), and this builder is shared across all of them via
+      # `mkBuildMavenPackage`; resolving to "" here lets the build phase skip the
+      # merge instead of failing to evaluate on a missing attribute. Laziness
+      # keeps `maven.defaultPluginsRepo` unforced when the guard is false.
+      defaultPluginsRepo = lib.optionalString (
+        useDefaultMavenPlugins && maven ? defaultPluginsRepo
+      ) "${maven.defaultPluginsRepo}/default-plugins-repo";
+
       writeProxySettings = writers.writePython3 "write-proxy-settings" { } ./maven-proxy.py;
 
       fetchedMavenDeps = stdenv.mkDerivation (
@@ -152,6 +164,17 @@ let
           runHook preBuild
 
           mvnDeps=$(cp -dpR ${fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
+
+          # Merge this Maven version's implicit default plugins into the build
+          # repository. Empty when the Maven in use does not provide them (see
+          # the defaultPluginsRepo binding above), in which case the merge is
+          # skipped.
+          defaultPluginsRepo=${lib.escapeShellArg defaultPluginsRepo}
+          if [ -n "$defaultPluginsRepo" ]; then
+            cp -dpRn "$defaultPluginsRepo/." "$mvnDeps/.m2/"
+            chmod +w -R "$mvnDeps/.m2"
+          fi
+
           runHook afterDepsSetup
           mvn ${mvnGoal} ${
             if mvnOffline then "-o" else ""
diff --git a/pkgs/by-name/ma/maven/default-plugins.nix b/pkgs/by-name/ma/maven/default-plugins.nix
new file mode 100644
index 000000000000..bc8a27ff10fa
--- /dev/null
+++ b/pkgs/by-name/ma/maven/default-plugins.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  jdk,
+  jre-generate-cacerts,
+  maven,
+  writers,
+}:
+# A local Maven repository (`$out/default-plugins-repo`) containing the plugins that this Maven
+# version binds *implicitly* for the standard lifecycles, plus the version
+# defaults from the super POM's `pluginManagement`. `buildMavenPackage` merges
+# this repository into the build-time local repository so that packages which
+# do not pin their plugin versions keep resolving after a Maven upgrade, without
+# baking the plugins into each package's fixed-output derivation (which would
+# force recomputing every `mvnHash` on a Maven bump).
+let
+  writeProxySettings = writers.writePython3 "write-proxy-settings" { } ./maven-proxy.py;
+  extractDefaultPlugins =
+    writers.writePython3 "extract-default-plugins" { }
+      ./extract-default-plugins.py;
+in
+stdenv.mkDerivation {
+  pname = "maven-default-plugins";
+  inherit (maven) version;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ maven ];
+
+  env.JAVA_HOME = jdk;
+
+  impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
+  buildPhase = ''
+    runHook preBuild
+
+    MAVEN_EXTRA_ARGS="-B"
+
+    # handle proxy
+    if [[ -n "''${HTTP_PROXY-}" ]] || [[ -n "''${HTTPS_PROXY-}" ]] || [[ -n "''${NO_PROXY-}" ]];then
+      mvnSettingsFile="$(mktemp -d)/settings.xml"
+      ${writeProxySettings} $mvnSettingsFile
+      MAVEN_EXTRA_ARGS="$MAVEN_EXTRA_ARGS -s=$mvnSettingsFile"
+    fi
+
+    # handle cacert by populating a trust store on the fly
+    if [[ -n "''${NIX_SSL_CERT_FILE-}" ]] && [[ "''${NIX_SSL_CERT_FILE-}" != "/no-cert-file.crt" ]];then
+      echo "using ''${NIX_SSL_CERT_FILE-} as trust store"
+      ${jre-generate-cacerts} ${lib.getBin jdk}/bin/keytool $NIX_SSL_CERT_FILE
+
+      MAVEN_EXTRA_ARGS="$MAVEN_EXTRA_ARGS -Djavax.net.ssl.trustStore=cacerts -Djavax.net.ssl.trustStorePassword=changeit"
+    fi
+
+    for artifact in $(${extractDefaultPlugins} ${maven}/maven/lib)
+    do
+      echo "downloading default plugin $artifact"
+      mvn $MAVEN_EXTRA_ARGS dependency:get -Dartifact="$artifact" -Dmaven.repo.local=$out/default-plugins-repo
+    done
+
+    runHook postBuild
+  '';
+
+  # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
+  installPhase = ''
+    runHook preInstall
+
+    find $out -type f \( \
+      -name \*.lastUpdated \
+      -o -name resolver-status.properties \
+      -o -name _remote.repositories \) \
+      -delete
+
+    runHook postInstall
+  '';
+
+  # don't do any fixup
+  dontFixup = true;
+  # The implicit plugin versions are baked into each Maven release, so this
+  # hash only changes when maven is upgraded. It is kept up to date by maven's
+  # passthru.updateScript (nix-update --subpackage defaultPluginsRepo).
+  outputHashMode = "recursive";
+  outputHash = "sha256-0wdHUTWO+sO8ZLKgMYB7XF3ExFNz/sxxhvPiLhm35Gk=";
+}
diff --git a/pkgs/by-name/ma/maven/extract-default-plugins.py b/pkgs/by-name/ma/maven/extract-default-plugins.py
new file mode 100644
index 000000000000..baeb2652e548
--- /dev/null
+++ b/pkgs/by-name/ma/maven/extract-default-plugins.py
@@ -0,0 +1,77 @@
+"""
+Extract the coordinates of the plugins that a given Maven distribution uses
+*implicitly* when a project does not pin their versions:
+
+  * the lifecycle bindings baked into ``maven-core``
+    (``META-INF/plexus/*.xml``), e.g. resources, compiler, surefire, jar,
+    install, deploy, clean, site and the packaging specific plugins
+    (war, ear, ejb, rar, plugin); and
+  * the ``pluginManagement`` versions from the super POM shipped in
+    ``maven-model-builder`` (e.g. assembly, dependency, antrun, release).
+
+These versions are baked into each Maven release and therefore change on
+every Maven upgrade. The coordinates are printed one
+``groupId:artifactId:version`` per line on stdout.
+"""
+
+import glob
+import os
+import re
+import sys
+import xml.etree.ElementTree as ET
+import zipfile
+
+# Lifecycle bindings reference plugins as group:artifact:version[:goal].
+GAV_RE = re.compile(
+    r"org\.apache\.maven\.plugins:maven-[\w-]+-plugin:[0-9][\w.-]*"
+)
+
+
+def localname(tag):
+    return tag.rsplit("}", 1)[-1]
+
+
+def from_plexus(core_jar):
+    gavs = set()
+    with zipfile.ZipFile(core_jar) as jar:
+        for name in jar.namelist():
+            if name.startswith("META-INF/plexus/") and name.endswith(".xml"):
+                text = jar.read(name).decode("utf-8", "replace")
+                gavs.update(GAV_RE.findall(text))
+    return gavs
+
+
+def from_super_pom(model_jar):
+    gavs = set()
+    with zipfile.ZipFile(model_jar) as jar:
+        names = (n for n in jar.namelist() if n.endswith("pom-4.0.0.xml"))
+        for name in names:
+            root = ET.fromstring(jar.read(name))
+            for plugin in root.iter():
+                if localname(plugin.tag) != "plugin":
+                    continue
+                coords = {"groupId": "org.apache.maven.plugins"}
+                for child in plugin:
+                    field = localname(child.tag)
+                    if field in ("groupId", "artifactId", "version"):
+                        coords[field] = (child.text or "").strip()
+                artifact = coords.get("artifactId")
+                version = coords.get("version", "")
+                # Skip plugins without a concrete version (${...} refs).
+                if artifact and version and not version.startswith("${"):
+                    gavs.add(f"{coords['groupId']}:{artifact}:{version}")
+    return gavs
+
+
+def main(lib_dir):
+    gavs = set()
+    for jar in glob.glob(os.path.join(lib_dir, "maven-core-*.jar")):
+        gavs |= from_plexus(jar)
+    for jar in glob.glob(os.path.join(lib_dir, "maven-model-builder-*.jar")):
+        gavs |= from_super_pom(jar)
+    for gav in sorted(gavs):
+        print(gav)
+
+
+if __name__ == "__main__":
+    main(sys.argv[1])
diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
index fbdaaa80885f..473da8c1e6d3 100644
--- a/pkgs/by-name/ma/maven/package.nix
+++ b/pkgs/by-name/ma/maven/package.nix
@@ -4,6 +4,8 @@
   fetchurl,
   jdk_headless,
   makeWrapper,
+  nix-update-script,
+  runCommand,
   stdenvNoCC,
   testers,
 }:
@@ -67,6 +69,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
       buildMavenPackage = mkBuildMavenPackage finalAttrs.finalPackage;
 
+      # Local repository of the plugins this Maven version binds implicitly.
+      # Merged into the build-time repository by buildMavenPackage so a Maven
+      # upgrade does not require recomputing every package's mvnHash. The hash
+      # only changes when maven itself is upgraded.
+      defaultPluginsRepo = callPackage ./default-plugins.nix {
+        maven = finalAttrs.finalPackage;
+      };
+
+      # maven's src is a `mirror://apache` tarball, so the version is discovered
+      # from the upstream git tags instead, restricted to the 3.x series so it
+      # does not jump to the separate maven_4 package. The defaultPluginsRepo
+      # outputHash is bumped in the same run via --subpackage.
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--url"
+          "https://github.com/apache/maven"
+          "--version-regex"
+          "maven-(3\\..*)"
+          "--subpackage"
+          "defaultPluginsRepo"
+        ];
+      };
+
       tests = {
         version = testers.testVersion {
           package = finalAttrs.finalPackage;
@@ -75,6 +100,37 @@ stdenvNoCC.mkDerivation (finalAttrs: {
               mvn --version
           '';
         };
+
+        # Regression test for defaultPluginsRepo: the plugins that Maven binds
+        # implicitly must actually be present and resolvable, otherwise offline
+        # builds of packages that do not pin plugin versions break after a
+        # Maven upgrade. Asserts against a fixed list of core lifecycle plugins
+        # (an independent source of truth, so a broken extractor cannot make
+        # the test vacuously pass).
+        defaultPlugins =
+          runCommand "maven-default-plugins-test"
+            {
+              repo = finalAttrs.finalPackage.defaultPluginsRepo;
+            }
+            ''
+              plugins="$repo/.m2/org/apache/maven/plugins"
+              for plugin in \
+                maven-resources-plugin \
+                maven-compiler-plugin \
+                maven-surefire-plugin \
+                maven-jar-plugin \
+                maven-install-plugin \
+                maven-deploy-plugin \
+                maven-clean-plugin
+              do
+                if ! ls "$plugins/$plugin"/*/"$plugin"-*.jar >/dev/null 2>&1; then
+                  echo "default plugin $plugin missing from defaultPluginsRepo" >&2
+                  exit 1
+                fi
+                echo "found $plugin"
+              done
+              touch "$out"
+            '';
       };
     };
 
