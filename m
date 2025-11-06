From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Thu, 06 Nov 2025 05:19:19 +0000
Message-ID: <449037.rc2497456341@nixpkgs.nixlore.dev>
In-Reply-To: <449037.rc2466844830@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev> <449037.rc2466844830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#discussion_r2497456341
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -203,12 +206,36 @@ let
> [...]
> +
> +          # Just use the existing gradle wrapper (usually called `gradlew`).
> +          mkdir -p $out/bin
> +          cp bin/gradle $out/bin
> +          patchShebangs --host $out/bin/gradle
> +
> +          # Use the path where we installed Gradle, and delete
> +          # the default memory setting to preserve compatibility with prior nixpkgs versions

I looked, here's the diff between an Android gradlew and ours:

```diff
--- result/bin/.gradle-wrapped  1969-12-31 16:00:01.000000000 -0800
+++ /home/numinit/AndroidStudioProjects/AndroidTest/gradlew     2024-11-10 12:41:13.987173388 -0800
@@ -1,4 +1,4 @@
-#!/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/sh
+#!/bin/sh
 
 #
 # Copyright © 2015-2021 the original authors.
@@ -86,7 +86,8 @@
 # shellcheck disable=SC2034
 APP_BASE_NAME=${0##*/}
 # Discard cd standard output in case $CDPATH is set (https://github.com/gradle/gradle/issues/25036)
-APP_HOME=$( cd -P "${APP_HOME:-./}.." > /dev/null && printf '%s\n' "$PWD" ) || exit
+APP_HOME=$( cd -P "${APP_HOME:-./}" > /dev/null && printf '%s
+' "$PWD" ) || exit
 
 # Use the maximum available, or set MAX_FD != -1 to use that value.
 MAX_FD=maximum
@@ -114,7 +115,7 @@
   NONSTOP* )        nonstop=true ;;
 esac
 
-CLASSPATH="\\\"\\\""
+CLASSPATH=$APP_HOME/gradle/wrapper/gradle-wrapper.jar
 
 
 # Determine the Java command to use to start the JVM.
@@ -202,10 +203,10 @@
 
 
 # Add default JVM options here. You can also use JAVA_OPTS and GRADLE_OPTS to pass JVM options to this script.
-DEFAULT_JVM_OPTS='"-Xmx64m" "-Xms64m"'" \"-javaagent:$APP_HOME/lib/gradle/lib/agents/gradle-instrumentation-agent-8.14.3.jar\""
+DEFAULT_JVM_OPTS='"-Xmx64m" "-Xms64m"'
 
 # Collect all arguments for the java command:
-#   * DEFAULT_JVM_OPTS, JAVA_OPTS, and optsEnvironmentVar are not allowed to contain shell fragments,
+#   * DEFAULT_JVM_OPTS, JAVA_OPTS, JAVA_OPTS, and optsEnvironmentVar are not allowed to contain shell fragments,
 #     and any embedded shellness will be escaped.
 #   * For example: A user cannot expect ${Hostname} to be expanded, as it is an environment variable and will be
 #     treated as '${Hostname}' itself on the command line.
@@ -213,7 +214,7 @@
 set -- \
         "-Dorg.gradle.appname=$APP_BASE_NAME" \
         -classpath "$CLASSPATH" \
-        -jar "$APP_HOME/lib/gradle/lib/gradle-gradle-cli-main-8.14.3.jar" \
+        org.gradle.wrapper.GradleWrapperMain \
         "$@"
 
 # Stop when "xargs" is not available.
```
