From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Sun, 12 Apr 2026 10:41:53 +0000
Message-ID: <506152.c4231324121@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4231324121
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's all very strange - I was able to build just fine under Ubuntu using the same approach.

When I tried again with Nix without pre-downloading the Kotlin archive AND removing `--nofetch` it now also works. I'm not sure why though, if I use `--nofetch` it works fine under Ubuntu, yet under Nix it complains it can't find the repos even before every trying to access `repo_cache`. My only guess is that `--nofetch` also needs the repos in `~/.cache` or something, because it does check these paths before erroring out.

**This means using `--all --force` for `bazel fetch` it actually works now.**

**I was then also able to remove `--all --force` again after patching the `.cmd` scripts** to actually use the proper path to the repository_cache so that their sub-build are included. That was probably the only actual issue in the end.
Still good to have `rules_python` dealt with, we'll probably need this in the next step for building PyCharm.

Next step is getting the actual build to work, it's already getting pretty far:
```
idea-oss-2026.1.tar.gz> [1,399 / 4,207] 6 actions running
idea-oss-2026.1.tar.gz>     @rules_java//toolchains:platformclasspath; 0s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz>     @rules_java//toolchains:platformclasspath; 0s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz>     Compiling java_tools/ijar/ijar.cc [for tool]; 0s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz>     @@abseil-cpp+//absl/strings:cordz_functions; 0s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz>     @rules_java//toolchains:platformclasspath; 0s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz> ERROR: /build/tmp.u0acA50HDn/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/rules_java++toolchains+remote_java_tools/BUILD:151:11: Compiling java_tools/ijar/ijar.cc [for tool] failed: (Exit 1): cc_wrapper.sh failed: error executing CppCompile command (from target @@rules_java++toolchains+remote_java_tools//:ijar_cc_binary_main) external/toolchains_llvm++llvm+llvm_toolchain/bin/cc_wrapper.sh -U_FORTIFY_SOURCE '--target=x86_64-unknown-linux-gnu' -fcolor-diagnostics -U_FORTIFY_SOURCE -fstack-protector -fno-omit-frame-pointer ... (remaining 49 arguments skipped)
idea-oss-2026.1.tar.gz>
idea-oss-2026.1.tar.gz> Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
idea-oss-2026.1.tar.gz> src/main/tools/linux-sandbox-pid1.cc:525: "execvp(external/toolchains_llvm++llvm+llvm_toolchain/bin/cc_wrapper.sh, 0x5555555d5550)": No such file or directory
```
