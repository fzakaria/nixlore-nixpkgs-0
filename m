From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.29.1 -> 0.31.1
Date: Thu, 05 Mar 2026 13:36:45 +0000
Message-ID: <494791.rc2890049395@nixpkgs.nixlore.dev>
In-Reply-To: <494791.rc2884483948@nixpkgs.nixlore.dev>
References: <494791@nixpkgs.nixlore.dev> <494791.rc2884483948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494791#discussion_r2890049395
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -52,11 +54,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      "-x"
>      "spotlessCheck"
> +    # disable the checks to work around this issue:
> +    # Could not determine the dependencies of task ':pkl-cli:check'.
> +    # > Could not create task ':pkl-cli:testStartJavaExecutableJdk17'.
> +    #    > Cannot find a Java installation on your machine (Linux 6.18.13 amd64) matching: {languageVersion=17, vendor=any vendor, implementation=vendor-specific, nativeImageCapable=false}. Toolchain auto-provisioning is not enabled.
> +    "-x"
> +    "check"

```diff
diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
index 79fd978d79c4..8df1f2e3bcc9 100644
--- a/pkgs/by-name/pk/pkl/package.nix
+++ b/pkgs/by-name/pk/pkl/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     # > Could not create task ':pkl-cli:testStartJavaExecutableJdk17'.
     #    > Cannot find a Java installation on your machine (Linux 6.18.13 amd64) matching: {languageVersion=17, vendor=any vendor, implementation=vendor-specific, nativeImageCapable=false}. Toolchain auto-provisioning is not enabled.
     "-x"
-    "check"
+    ":pkl-cli:testStartJavaExecutableJdk17"
     "-DreleaseBuild=true"
     "-Dorg.gradle.java.home=${jdk}"
     "-Porg.gradle.java.installations.auto-download=false"
```
nix log /nix/store/8qrd273bxsks61fw8dn5manzjjfm74pn-pkl-0.31.0.drv
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sb6qkk703s4jbi2nqh864fqzp1dq534r-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/9gh9va1n6h75kpmrd1jwjrp3awqlfyr2-fix_kotlin_classpath.patch
patching file pkl-gradle/pkl-gradle.gradle.kts
applying patch /nix/store/rfbw6k2kj8csirllflfx4x3dd72lxw1g-disable_gradle_codegen_tests.patch
patching file pkl-gradle/src/test/kotlin/org/pkl/gradle/JavaCodeGeneratorsTest.kt
patching file pkl-gradle/src/test/kotlin/org/pkl/gradle/KotlinCodeGeneratorsTest.kt
applying patch /nix/store/jy8vyjjpcxdcn7r30ix2g3izli487921-disable_bad_tests.patch
patching file pkl-cli/src/test/kotlin/org/pkl/cli/CliEvaluatorTest.kt
Hunk #1 succeeded at 1583 (offset 86 lines).
applying patch /nix/store/rh58cvbdqcbp933iyam4dbqaich9w5gp-repair_org.msgpack-msgpack-core_lockfiles.patch
patching file pkl-commons-test/gradle.lockfile
patching file pkl-config-java/gradle.lockfile
patching file pkl-config-kotlin/gradle.lockfile
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/build/tmp.Q4ASkydSRc /build/source
/build/source
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8
Owner: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Issuer: CN=example.org, OU=a, O=a, L=a, ST=a, C=AL
Serial number: 4d4e5f38fa5d139185e752470c48b15dfd765eed
Valid from: Thu Mar 05 13:33:12 UTC 2026 until: Fri Mar 06 13:33:12 UTC 2026
Certificate fingerprints:
	 SHA1: 10:CE:9D:F1:E0:72:BC:90:7A:4D:9D:2A:7C:D8:00:46:B7:5F:AE:A7
	 SHA256: B6:7E:84:AE:62:6D:BD:34:38:5E:D1:E3:D8:01:57:72:E9:D2:F2:E0:89:D8:6C:E5:67:E9:D2:27:FC:01:80:B2
Signature algorithm name: SHA256withRSA
Subject Public Key Algorithm: 2048-bit RSA key
Version: 3

Extensions: 

#1: ObjectId: 2.5.29.35 Criticality=false
AuthorityKeyIdentifier [
KeyIdentifier [
0000: C7 47 28 B4 B3 D9 D0 53   30 77 75 F4 79 09 F8 56  .G(....S0wu.y..V
0010: 96 52 10 37                                        .R.7
]
]

#2: ObjectId: 2.5.29.19 Criticality=true
BasicConstraints:[
  CA:true
  PathLen: no limit
]

#3: ObjectId: 2.5.29.14 Criticality=false
SubjectKeyIdentifier [
KeyIdentifier [
0000: C7 47 28 B4 B3 D9 D0 53   30 77 75 F4 79 09 F8 56  .G(....S0wu.y..V
0010: 96 52 10 37                                        .R.7
]
]

Trust this certificate? [no]:  Certificate was added to keystore
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8

Welcome to Gradle 9.3.1!

Here are the highlights of this release:
 - Test reporting improvements
 - Error and warning improvements
 - Build authoring improvements

For more details see https://docs.gradle.org/9.3.1/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 
Type-safe project accessors is an incubating feature.
> Task :buildSrc:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :buildSrc:generateExternalPluginSpecBuilders
> Task :buildSrc:extractPrecompiledScriptPluginPlugins
> Task :buildSrc:generateScriptPluginAdapters
> Task :buildSrc:pluginDescriptors
> Task :buildSrc:processResources
> Task :buildSrc:compilePluginsBlocks
> Task :buildSrc:generatePrecompiledScriptPluginAccessors

> Task :buildSrc:compileKotlin
w: file:///build/source/buildSrc/src/main/kotlin/pklGradlePluginTest.gradle.kts:26:7 'fun task(name: String, configureAction: Action<in Task>): Task' is deprecated. Deprecated in Java.
w: file:///build/source/buildSrc/src/main/kotlin/pklGradlePluginTest.gradle.kts:35:7 'fun task(name: String, configureAction: Action<in Task>): Task' is deprecated. Deprecated in Java.
w: file:///build/source/buildSrc/src/main/kotlin/pklGradlePluginTest.gradle.kts:52:7 'fun task(name: String, configureAction: Action<in Task>): Task' is deprecated. Deprecated in Java.
w: file:///build/source/buildSrc/src/main/kotlin/pklGradlePluginTest.gradle.kts:67:7 'fun task(name: String, configureAction: Action<in Task>): Task' is deprecated. Deprecated in Java.
w: file:///build/source/buildSrc/src/main/kotlin/pklGradlePluginTest.gradle.kts:77:7 'fun task(name: String, configureAction: Action<in Task>): Task' is deprecated. Deprecated in Java.

> Task :buildSrc:compileJava NO-SOURCE
> Task :buildSrc:compileGroovy NO-SOURCE
> Task :buildSrc:classes
> Task :buildSrc:jar

[Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html

FAILURE: Build failed with an exception.

* What went wrong:
A problem occurred configuring project ':pkl-cli'.
> Could not create task ':pkl-cli:testStartJavaExecutableJdk17'.
   > Cannot find a Java installation on your machine (Linux 6.19.5 amd64) matching: {languageVersion=17, vendor=any vendor, implementation=vendor-specific, nativeImageCapable=false}. Toolchain auto-provisioning is not enabled.

* Try:
> Learn more about toolchain auto-detection and auto-provisioning at https://docs.gradle.org/9.3.1/userguide/toolchains.html#sec:auto_detection.
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.3.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 1m 17s
9 actionable tasks: 9 executed
```
