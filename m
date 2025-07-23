From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.9.5 -> 0.10.3
Date: Wed, 23 Jul 2025 23:30:07 +0000
Message-ID: <427061.c3111264670@nixpkgs.nixlore.dev>
In-Reply-To: <427061@nixpkgs.nixlore.dev>
References: <427061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427061#issuecomment-3111264670
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried now with the latest changes and fails

```
   Compiling sha1_smol v1.0.1
   Compiling native-dialog v0.9.0
   Compiling urlencoding v2.1.3
error: theseus@1.0.0-local: Gradle build failed with exit status: 1
error: failed to run custom build command for `theseus v1.0.0-local (/build/source/packages/app-lib)`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/theseus-5f7875e580f4fd03/build-script-build` (exit status: 1)
  --- stdout
  cargo::rerun-if-changed=java/gradle
  cargo::rerun-if-changed=java/src
  cargo::rerun-if-changed=java/build.gradle.kts
  cargo::rerun-if-changed=java/settings.gradle.kts
  cargo::rerun-if-changed=java/gradle.properties
  cargo::rustc-env=JAVA_JARS_DIR=/build/source/target/x86_64-unknown-linux-gnu/release/build/theseus-a8c2d4c3bef3f3b7/out/java/libs

  Welcome to Gradle 8.14.3!

  Here are the highlights of this release:
   - Java 24 support
   - GraalVM Native Image toolchain selection
   - Enhancements to test reporting
   - Build Authoring improvements

  For more details see https://docs.gradle.org/8.14.3/release-notes.html

  Starting a Gradle Daemon (subsequent builds will be faster)
  Calculating task graph as no cached configuration is available for tasks: build
  Configuration cache entry stored.
  cargo::error=Gradle build failed with exit status: 1

  --- stderr

  FAILURE: Build failed with an exception.

  * Where:
  Settings file '/build/source/packages/app-lib/java/settings.gradle.kts' line: 1

  * What went wrong:
  Plugin [id: 'org.gradle.toolchains.foojay-resolver-convention', version: '0.10.0'] was not found in any of the following sources:

  - Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
  - Included Builds (No included builds contain this plugin)
  - Plugin Repositories (could not resolve plugin artifact 'org.gradle.toolchains.foojay-resolver-convention:org.gradle.toolchains.foojay-resolver-convention.gradle.plugin:0.10.0')
    Searched in the following repositories:
      Gradle Central Plugin Repository

  * Try:
  > Run with --stacktrace option to get the stack trace.
  > Run with --info or --debug option to get more log output.
  > Run with --scan to get full insights.
  > Get more help at https://help.gradle.org.

  BUILD FAILED in 12s
warning: build failed, waiting for other jobs to finish...
       Error failed to build app:
```
