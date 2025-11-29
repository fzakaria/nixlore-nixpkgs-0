From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Sat, 29 Nov 2025 05:24:59 +0000
Message-ID: <449037.c3591009237@nixpkgs.nixlore.dev>
In-Reply-To: <449037@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#issuecomment-3591009237
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, I looked at all the failures:

---

### `x86_64-linux`

  :x: 18 packages failed to build:

- gscan2pdf
- gscan2pdf.man
- jextract-21
- lomiri.lomiri-docviewer-app
- modrinth-app
- modrinth-app-unwrapped
- moneydance
- paperwork
- paperwork.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- velocity

---

- gscan2pdf: mentioned, not even a Gradle project, flaky test
- jextract-21: Gradle project, failing in master (JDK segfaults)
- velocity: Gradle project, failing in master (incorrect JDK version)

## jextract-21

<pre>
> Task :verify FAILED
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007ffff741e8bd, pid=584, tid=585
#
# JRE version: OpenJDK Runtime Environment (21.0.9) (build 21.0.9+-nixos)
# Java VM: OpenJDK 64-Bit Server VM (21.0.9+-nixos, mixed mode, tiered, compressed oops, compressed class ptrs, g1 gc, linux-amd64)
# Problematic frame:
# C  [libc.so.6+0x1208bd]  syscall+0x1d
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/x0gpflswk3nyxclbs111qj2xfw927y22-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h %d %F" (or dumping to /build/so)
#
# An error report file with more information is saved as:
# /build/source/hs_err_pid584.log
#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
#
Aborted (core dumped)

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':verify'.
> Process 'command '/build/source/build/jextract/bin/jextract'' finished with non-zero exit value 134

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 4s
7 actionable tasks: 1 executed, 6 up-to-date
</pre>

## velocity

<pre>
FAILURE: Build failed with an exception.

* What went wrong:
A problem occurred configuring project ':velocity-proxy'.
> Could not resolve all artifacts for configuration 'classpath'.
   > Could not resolve io.papermc:fill-gradle:1.0.3.
     Required by:
         project :velocity-proxy > io.papermc.fill.gradle:io.papermc.fill.gradle.gradle.plugin:1.0.3
      > Dependency requires at least JVM runtime version 21. This build uses a Java 17 JVM.

* Try:
> Run this build using a Java 21 or newer JVM.
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 2m 53s
9 actionable tasks: 9 executed
</pre>

Additionally, I see similar behavior between master and this change. We always get:
```
To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gd.
Daemon will be stopped at the end of the build 
```
So I think the current approach will work fine and isn't even changing behavior from master.
