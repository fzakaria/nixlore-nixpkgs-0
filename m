From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto11: 11.0.29.7.1 -> 11.0.30.7.1
Date: Thu, 05 Feb 2026 13:19:53 +0000
Message-ID: <487228.c3853611645@nixpkgs.nixlore.dev>
In-Reply-To: <487228@nixpkgs.nixlore.dev>
References: <487228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487228#issuecomment-3853611645
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_!!! The compilation fails with a different error I cannot grasp. That's why this is a DRAFT PR for now !!!_

Here is the error message (I believe):
```
...
corretto11> Compiling 3 files for BUILD_VM_COMPILER_SERVICEPROVIDER_PROCESSOR
corretto11> make[3]: *** [CompileInterimRmic.gmk:65: /build/source/installers/linux/universal/tar/corretto-build/buildRoot/build/linux-x86_64-normal-server-release/buildtools/interim_rmic_modules/jdk.rmic.interim/_the.BUILD_jdk.rmic.interim_batch] Error 1
corretto11> make[3]: *** [CompileToolsHotspot.gmk:50: /build/source/installers/linux/universal/tar/corretto-build/buildRoot/build/linux-x86_64-normal-server-release/buildtools/jdk.vm.compiler.match.processor/_the.BUILD_VM_COMPILER_MATCH_PROCESSOR_batch] Error 1
corretto11> make[3]: *** Waiting for unfinished jobs....
corretto11> make[2]: *** [make/Main.gmk:79: interim-rmic] Error 2
corretto11> make[2]: *** Waiting for unfinished jobs....
corretto11> make[3]: *** [CompileToolsHotspot.gmk:108: /build/source/installers/linux/universal/tar/corretto-build/buildRoot/build/linux-x86_64-normal-server-release/buildtools/jdk.vm.compiler.serviceprovider.processor/_the.BUILD_VM_COMPILER_SERVICEPROVIDER_PROCESSOR_batch] Error 1
corretto11> make[3]: *** [CompileToolsHotspot.gmk:93: /build/source/installers/linux/universal/tar/corretto-build/buildRoot/build/linux-x86_64-normal-server-release/buildtools/jdk.vm.compiler.replacements.verifier/_the.BUILD_VM_COMPILER_REPLACEMENTS_PROCESSOR_batch] Error 1
corretto11> make[3]: *** [CompileToolsHotspot.gmk:79: /build/source/installers/linux/universal/tar/corretto-build/buildRoot/build/linux-x86_64-normal-server-release/buildtools/jdk.vm.compiler.options.processor/_the.BUILD_VM_COMPILER_OPTIONS_PROCESSOR_batch] Error 1
corretto11> make[3]: *** [CompileToolsHotspot.gmk:65: /build/source/installers/linux/universal/tar/corretto-build/buildRoot/build/linux-x86_64-normal-server-release/buildtools/jdk.vm.compiler.nodeinfo.processor/_the.BUILD_VM_COMPILER_NODEINFO_PROCESSOR_batch] Error 1
corretto11> make[2]: *** [make/Main.gmk:91: buildtools-hotspot] Error 2
corretto11> make[3]: *** [CompileToolsJdk.gmk:48: /build/source/installers/linux/universal/tar/corretto-build/buildRoot/build/linux-x86_64-normal-server-release/buildtools/jdk_tools_classes/_the.BUILD_TOOLS_JDK_batch] Error 1
corretto11> make[3]: *** Waiting for unfinished jobs....
corretto11> make[3]: *** [CompileToolsJdk.gmk:76: /build/source/installers/linux/universal/tar/corretto-build/buildRoot/build/linux-x86_64-normal-server-release/buildtools/depend/_the.COMPILE_DEPEND_batch] Error 1
corretto11> make[2]: *** [make/Main.gmk:85: buildtools-jdk] Error 2
corretto11> Creating support/modules_libs/java.base/jrt-fs.jar
...

...
corretto11> === Output from failing command(s) repeated here ===
corretto11> * For target buildtools_depend__the.COMPILE_DEPEND_batch:
corretto11> * For target buildtools_interim_rmic_modules_jdk.rmic.interim__the.BUILD_jdk.rmic.interim_batch:
corretto11> * For target buildtools_jdk.vm.compiler.match.processor__the.BUILD_VM_COMPILER_MATCH_PROCESSOR_batch:
corretto11> * For target buildtools_jdk.vm.compiler.nodeinfo.processor__the.BUILD_VM_COMPILER_NODEINFO_PROCESSOR_batch:
corretto11> * For target buildtools_jdk.vm.compiler.options.processor__the.BUILD_VM_COMPILER_OPTIONS_PROCESSOR_batch:
corretto11> * For target buildtools_jdk.vm.compiler.replacements.verifier__the.BUILD_VM_COMPILER_REPLACEMENTS_PROCESSOR_batch:
corretto11> * For target buildtools_jdk.vm.compiler.serviceprovider.processor__the.BUILD_VM_COMPILER_SERVICEPROVIDER_PROCESSOR_batch:
corretto11> * For target buildtools_jdk_tools_classes__the.BUILD_TOOLS_JDK_batch:
...
```

The problem is that there is actually no output. From various testing (using the breakpoint hook) I somehow feel this is due to the processing trying to do network access (though I'm not sure, maybe localhost, maybe not at all). I don't know what is going on and I am a bit lost.

I see that jdk11 is already updated to [11.0.31+0](https://github.com/NixOS/nixpkgs/commit/2fb78891aeaa6255b279ec8ad93b826799d0cefa) (fix the glibc issue, btw) so I infer that the problem is within corretto itself. I looked into the (recent) diff between corretto and jdk but could not spot anything that would explain a network access that hasn't been there.


---
