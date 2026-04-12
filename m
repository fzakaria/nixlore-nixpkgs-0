From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Sun, 12 Apr 2026 18:19:43 +0000
Message-ID: <506152.c4232305346@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4232305346
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually got pretty far into the build now, but now `ijar` hits again:
```
idea-oss-2026.1.tar.gz> ERROR: /build/tmp.rUjMqVpEzF/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/lib+/ant/lib/BUILD.bazel:4:12: Extracting interface for jar ant/lib/ant-commons-logging.jar failed: (Exit 1): ijar_cc_binary failed: error executing JavaIjar command (from target @@lib+//ant/lib:ant) bazel-out/k8-opt-exec/bin/external/rules_java++toolchains+remote_java_tools/ijar_cc_binary external/lib+/ant/lib/ant-commons-logging.jar ... (remaining 3 arguments skipped)
idea-oss-2026.1.tar.gz>
idea-oss-2026.1.tar.gz> Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
idea-oss-2026.1.tar.gz> src/main/tools/linux-sandbox-pid1.cc:525: "execvp(bazel-out/k8-opt-exec/bin/external/rules_java++toolchains+remote_java_tools/ijar_cc_binary, 0x5555555d5010)": No such file or directory
idea-oss-2026.1.tar.gz> [1,977 / 4,574] 44 actions running
idea-oss-2026.1.tar.gz>     ...//absl/time/internal/cctz:time_zone; 3s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz>     @lib//ant/lib:ant; 0s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz>     @lib//ant/lib:ant; 0s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz>     Extracting interface for jar ant/lib/ant.jar; 0s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz>     @lib//ant/lib:ant; 0s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz>     @lib//ant/lib:ant; 0s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz>     @lib//ant/lib:ant; 0s disk-cache, linux-sandbox
idea-oss-2026.1.tar.gz> Target //build:i_build_target failed to build
idea-oss-2026.1.tar.gz> Use --verbose_failures to see the command lines of failed build steps.
idea-oss-2026.1.tar.gz> INFO: Elapsed time: 101.854s, Critical Path: 12.26s
idea-oss-2026.1.tar.gz> INFO: 2021 processes: 1525 internal, 496 linux-sandbox.
idea-oss-2026.1.tar.gz> ERROR: Build did NOT complete successfully
```

(There are more, that's just the last one).

And I can't figure out what to do with this. I patched every single path I could find that leads to it trying to use the prebuilt versions of ijar. My only guess is that some modules use older rules_java versions that aren't affected by the `single_version_override` patches, but that should override it for the entire workspace. 

---

Committed the current state. I had to replace `toolchains_llvm` with `llvm` (https://github.com/hermeticbuild/hermetic-llvm) but that actually just worked (at least up until the failure above).

@boltzmannrain 
> Do you know how to get the final artifact? I managed to manually build installer and run it, but output looks incomplete
> 
> ```
> $ SOURCE_DATE_EPOCH=1775948377 bazel run //build:i_build_target -- -Dintellij.build.target.os=linux -Dintellij.build.target.arch=x64
> ```
> 
> some logs in console and files under `out/idea-ce/` but it doesn't match `idea-2026.1.tar.gz ` from https://github.com/JetBrains/intellij-community/releases/tag/idea%2F2026.1 and doesn't seem to have `idea-oss`, `idea`, `idea.sh` or similar executable

Checked the raw GitHub Actions artifacts, they are all supposed to be there after successfully running the installer like you are doing (also traced the arguments, pretty sure it's correct).

> those are downloads made by installer and not coming through bazel, when packaged will need to be handled

Just great. We already have some patches for the (old) installer but this is a new one. I can't imagine they changed the actual installer too much and would think it's the same as in the JPS build before? In any case, if we can reliably get to that point I'm sure that's solvable as well.

---

And you are now able to build? And not running into that ijar issue? Did you not run into llvm issues?
Have you pushed your changes somewhere, I'd like to compare them. I only tried the repo cache approach so far, maybe vendorDir side-steps some of these issues.
