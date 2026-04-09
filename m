From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Thu, 09 Apr 2026 08:17:35 +0000
Message-ID: <506152.c4212678232@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4212678232
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the `ijar` issue fixed (even though the patch proposed in that issue didn't work, I had to patch it out in `rules_java/toolchains/BUILD`), and I even got JetBrains custom version of Bazel to compile, however I'm currently still stuck on `bazelRepoCache` with this cryptic error and I can't figure out whats going wrong:

```
INFO: Analyzed target //:jps-to-bazel (368 packages loaded, 5458 targets configured).
ERROR: /build/tmp.JKgRvoM9Yt/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/rules_java+/toolchains/BUILD:321:14: JavaToolchainCompileClasses external/rules_java+/toolchains/platformclasspath_classes [for tool] failed: (Exit 1): javac failed: error executing JavaToolchainCompileClasses command (from target @@rules_java+//toolchains:platformclasspath) external/rules_java++toolchains+remotejdk21_linux/bin/javac -source 8 -target 8 -Xlint:-options -J-XX:-UsePerfData -d ... (remaining 2 arguments skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
src/main/tools/linux-sandbox-pid1.cc:525: "execvp(external/rules_java++toolchains+remotejdk21_linux/bin/javac, 0x5555555d5130)": No such file or directory
ERROR: /build/tmp.JKgRvoM9Yt/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/rules_java+/toolchains/BUILD:321:14: JavaToolchainCompileClasses external/rules_java+/toolchains/platformclasspath_classes failed: (Exit 1): javac failed: error executing JavaToolchainCompileClasses command (from target @@rules_java+//toolchains:platformclasspath) external/rules_java++toolchains+remotejdk21_linux/bin/javac -source 8 -target 8 -Xlint:-options -J-XX:-UsePerfData -d ... (remaining 2 arguments skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
src/main/tools/linux-sandbox-pid1.cc:525: "execvp(external/rules_java++toolchains+remotejdk21_linux/bin/javac, 0x5555555d5130)": No such file or directory
Target //:jps-to-bazel failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 34.529s, Critical Path: 0.17s
INFO: 226 processes: 205 internal, 21 linux-sandbox.
ERROR: Build did NOT complete successfully
ERROR: Build failed. Not running target
```

I guess it's missing the JDK somehow? But I'm unsure how to get it in there. Probably simple, but it already took me waaaay to long to figure out why on earth it didn't find the CC toolchain (seriously trying to figure out the path Bazel takes in its compilation feels like reading eldritch runes), only to realize I had to remove `BAZEL_DO_NOT_DETECT_CPP_TOOLCHAIN` from JetBrains' `.babelrc`. Maybe it's similiar for Java? Would like a hint from someone who knows Bazel better
