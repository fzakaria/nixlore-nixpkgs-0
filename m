From: "HeroBrine1st" <HeroBrine1st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Thu, 23 Jul 2026 15:57:13 +0000
Message-ID: <531637.c5060553824@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637#issuecomment-5060553824
X-GitHub-Login: HeroBrine1st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's sad. I just ran nixpkgs-review, so I'm dropping message below with no additional refinement. Thank you for your work.

I also wanted to ask about system requirements to build at least *something*. I have a 16G RAM VM (I can increase it, it's just I want to have headroom for future VMs and I used an existing one) with 85G disk space available and if it happened to build correctly, I'd tell it as data point... well, I guess next best idea is to package JetBrains github releases (which are still OSS)?

---

I tried to run nixpkgs-review at this revision (4f1e2927d6ec8bdb724e87384ba44b041d36c8d3) for idea-oss, but it fails with 404:

First run, 404
I didn't capture derivation path but it's bazelRepoCache
```
       > Analyzing: target //:jps-to-bazel (219 packages loaded, 6395 targets configured)
       >
       > WARNING: Download from https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/releases/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar failed: class java.io.FileNotFoundException GET returned 404 Not Found
       > INFO: Repository rules_jvm_external++maven+commons_io_commons_io_sources_2_18_0 instantiated at:
       >   <builtin>: in <toplevel>
       > Repository rule http_file defined at:
       >   /build/tmp.rBLbP8ce8b/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/bazel_tools/tools/build_defs/repo/http.bzl:522:28: in <toplevel>
       > ERROR: /build/tmp.rBLbP8ce8b/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/bazel_tools/tools/build_defs/repo/http.bzl:216:33: An error occurred during the fetch of repository 'rules_jvm_external++maven+commons_io_commons_io_sources_2_18_0':
       >    Traceback (most recent call last):
       > 	File "/build/tmp.rBLbP8ce8b/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/bazel_tools/tools/build_defs/repo/http.bzl", line 216, column 33, in _http_file_impl
       > 		download_info = ctx.download(
       > Error in download: java.io.IOException: Error downloading [https://cache-redirector.jetbrains.com/download.jetbrains.com/teamcity-repository/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar, https://cache-redirector.jetbrains.com/intellij-dependencies/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar, https://cache-redirector.jetbrains.com/repo1.maven.org/maven2/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar, https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/releases/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar] to /build/tmp.rBLbP8ce8b/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/rules_jvm_external++maven+commons_io_commons_io_sources_2_18_0/file/v1/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar: GET returned 404 Not Found
       > Analyzing: target //:jps-to-bazel (219 packages loaded, 6395 targets configured)
       >
       > ERROR: no such package '@@rules_jvm_external++maven+commons_io_commons_io_sources_2_18_0//file': java.io.IOException: Error downloading [https://cache-redirector.jetbrains.com/download.jetbrains.com/teamcity-repository/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar, https://cache-redirector.jetbrains.com/intellij-dependencies/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar, https://cache-redirector.jetbrains.com/repo1.maven.org/maven2/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar, https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/releases/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar] to /build/tmp.rBLbP8ce8b/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/rules_jvm_external++maven+commons_io_commons_io_sources_2_18_0/file/v1/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar: GET returned 404 Not Found
       > ERROR: /build/tmp.rBLbP8ce8b/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/rules_jvm_external++maven+j2b_maven/BUILD:170:10: @@rules_jvm_external++maven+j2b_maven//:commons_io_commons_io_sources_2_18_0_extension depends on @@rules_jvm_external++maven+commons_io_commons_io_sources_2_18_0//file:file in repository @@rules_jvm_external++maven+commons_io_commons_io_sources_2_18_0 which failed to fetch. no such package '@@rules_jvm_external++maven+commons_io_commons_io_sources_2_18_0//file': java.io.IOException: Error downloading [https://cache-redirector.jetbrains.com/download.jetbrains.com/teamcity-repository/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar, https://cache-redirector.jetbrains.com/intellij-dependencies/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar, https://cache-redirector.jetbrains.com/repo1.maven.org/maven2/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar, https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/releases/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar] to /build/tmp.rBLbP8ce8b/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/rules_jvm_external++maven+commons_io_commons_io_sources_2_18_0/file/v1/commons-io/commons-io/2.18.0/commons-io-2.18.0-sources.jar: GET returned 404 Not Found
       > Analyzing: target //:jps-to-bazel (219 packages loaded, 6395 targets configured)
       >
       > ERROR: Analysis of target '//:jps-to-bazel' failed; build aborted: Analysis failed
       > INFO: Elapsed time: 382.482s, Critical Path: 0.07s
       > INFO: 1 process: 1 internal.
       > ERROR: Build did NOT complete successfully
       > FAILED:
       > ERROR: Build failed. Not running target

```
I tried to reproduce it then and I got this two times:

Third run, connection timed out
```
error: Cannot build '/nix/store/3iaj6fv17zglzgf2wayybdm28wsdjr9d-bazelRepoCache.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/alh96h94g81zhva2v9zwdm0i0xpiz713-bazelRepoCache
       Last 25 log lines:
       > Analyzing: target //:jps-to-bazel (152 packages loaded, 5715 targets configured)
       >
       > WARNING: Download from https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/releases/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar failed: class java.io.IOException java.net.SocketTimeoutException: Read timed out
       > INFO: Repository rules_jvm_external++maven+com_jetbrains_intellij_platform_jps_model_impl_253_29346_138 instantiated at:
       >   <builtin>: in <toplevel>
       > Repository rule http_file defined at:
       >   /build/tmp.tOjYtuOpv1/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/bazel_tools/tools/build_defs/repo/http.bzl:522:28: in <toplevel>
       > ERROR: /build/tmp.tOjYtuOpv1/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/bazel_tools/tools/build_defs/repo/http.bzl:216:33: An error occurred during the fetch of repository 'rules_jvm_external++maven+com_jetbrains_intellij_platform_jps_model_impl_253_29346_138':
       >    Traceback (most recent call last):
       > 	File "/build/tmp.tOjYtuOpv1/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/bazel_tools/tools/build_defs/repo/http.bzl", line 216, column 33, in _http_file_impl
       > 		download_info = ctx.download(
       > Error in download: java.io.IOException: Error downloading [https://cache-redirector.jetbrains.com/download.jetbrains.com/teamcity-repository/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar, https://cache-redirector.jetbrains.com/intellij-dependencies/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar, https://cache-redirector.jetbrains.com/repo1.maven.org/maven2/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar, https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/releases/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar] to /build/tmp.tOjYtuOpv1/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/rules_jvm_external++maven+com_jetbrains_intellij_platform_jps_model_impl_253_29346_138/file/v1/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar: java.net.SocketTimeoutException: Read timed out
       > Analyzing: target //:jps-to-bazel (152 packages loaded, 5715 targets configured)
       >
       > ERROR: no such package '@@rules_jvm_external++maven+com_jetbrains_intellij_platform_jps_model_impl_253_29346_138//file': java.io.IOException: Error downloading [https://cache-redirector.jetbrains.com/download.jetbrains.com/teamcity-repository/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar, https://cache-redirector.jetbrains.com/intellij-dependencies/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar, https://cache-redirector.jetbrains.com/repo1.maven.org/maven2/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar, https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/releases/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar] to /build/tmp.tOjYtuOpv1/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/rules_jvm_external++maven+com_jetbrains_intellij_platform_jps_model_impl_253_29346_138/file/v1/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar: java.net.SocketTimeoutException: Read timed out
       > ERROR: /build/tmp.tOjYtuOpv1/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/rules_jvm_external++maven+j2b_maven/BUILD:851:10: @@rules_jvm_external++maven+j2b_maven//:com_jetbrains_intellij_platform_jps_model_impl_253_29346_138_extension depends on @@rules_jvm_external++maven+com_jetbrains_intellij_platform_jps_model_impl_253_29346_138//file:file in repository @@rules_jvm_external++maven+com_jetbrains_intellij_platform_jps_model_impl_253_29346_138 which failed to fetch. no such package '@@rules_jvm_external++maven+com_jetbrains_intellij_platform_jps_model_impl_253_29346_138//file': java.io.IOException: Error downloading [https://cache-redirector.jetbrains.com/download.jetbrains.com/teamcity-repository/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar, https://cache-redirector.jetbrains.com/intellij-dependencies/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar, https://cache-redirector.jetbrains.com/repo1.maven.org/maven2/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar, https://cache-redirector.jetbrains.com/www.jetbrains.com/intellij-repository/releases/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar] to /build/tmp.tOjYtuOpv1/.cache/bazel/_bazel_nixbld/1cb100679ae4aaf326e846078cdeea95/external/rules_jvm_external++maven+com_jetbrains_intellij_platform_jps_model_impl_253_29346_138/file/v1/com/jetbrains/intellij/platform/jps-model-impl/253.29346.138/jps-model-impl-253.29346.138.jar: java.net.SocketTimeoutException: Read timed out
       > Analyzing: target //:jps-to-bazel (152 packages loaded, 5715 targets configured)
       >
       > ERROR: Analysis of target '//:jps-to-bazel' failed; build aborted: Analysis failed
       > INFO: Elapsed time: 202.806s, Critical Path: 0.06s
       > INFO: 1 process: 1 internal.
       > ERROR: Build did NOT complete successfully
       > FAILED:
       > ERROR: Build failed. Not running target
       > 
       For full logs, run:
         nix log /nix/store/3iaj6fv17zglzgf2wayybdm28wsdjr9d-bazelRepoCache.drv
```
The problem is, it's the same 404. If I open first link after "Error in download: java.io.IOException: Error downloading [https://cach...", it redirects then returns 404, so I guess it's the same error but spiced with some kind of network malfunction on my end on later runs.
