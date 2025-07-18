From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk*: Update Jetbrains Java Runtime packages
Date: Fri, 18 Jul 2025 07:27:43 +0000
Message-ID: <426285.c3087756419@nixpkgs.nixlore.dev>
In-Reply-To: <426285@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285#issuecomment-3087756419
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
I can confirm that PyCharm works correctly (x86_64-linux) , including markdown, jupyter cells and the cursor theme.

Edit: A segfault happened while checking a Jupyter file. Previous success was due to caching? At this point I think it's an unrelated issue, but it would be better if other users could confirm or deny this.
```
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007f1eff9f1734, pid=10036, tid=10217
#
# JRE version: OpenJDK Runtime Environment JBR-21.0.7+1-1038.58-jcef (21.0.7+1) (build 21.0.7+1-b1038.58)
# Java VM: OpenJDK 64-Bit Server VM JBR-21.0.7+1-1038.58-jcef (21.0.7+1-b1038.58, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-amd64)
# Problematic frame:
# C  [libjcef.so+0x1f1734]  std::__codecvt_utf8_utf16_base<char32_t>::do_unshift(__mbstate_t&, char*, char*, char*&) const+0x4
JNI global refs:
JNI global refs: 100, weak refs: 187

JNI global refs memory usage: 1491, weak refs: 2753

OOME stack traces (most recent first):
Classloader memory used:
Loader com.intellij.util.lang.PathClassLoader                                          : 115M
Loader bootstrap                                                                       : 35573K
Loader com.intellij.ide.plugins.cl.PluginClassLoader                                   : 30500K
Loader jdk.internal.loader.ClassLoaders$AppClassLoader                                 : 837K
Loader jdk.internal.loader.ClassLoaders$PlatformClassLoader                            : 441K
Loader sun.reflect.misc.MethodUtil                                                     : 3064B

Classes loaded by more than one classloader:
Class com.intellij.ultimate.PluginVerifier                                            : loaded 2 times (x 69B)

# An error report file with more information is saved as:
# /home/user/java_error_in_pycharm_10036.log
#
# If you would like to submit a bug report, please visit:
#   https://youtrack.jetbrains.com/issues/JBR
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
3670 [ERROR] xplat_launcher::java: [JVM] abort_hook

[error occurred during error reporting (), id 0x6, SIGABRT (0x6) at pc=0x00007f2005a9cf3c]
```
