From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Thu, 09 Apr 2026 14:06:11 +0000
Message-ID: <506152.c4214873614@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4214873614
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Those hints made me figure it out.
It was missing `zlib`, but the bigger issue is that the interpreter is wrong (prebuilt binary). I switched to the local JBR JDK thanks to your hint and it works now!

Had a bunch more fun issues, like `/usr/bin/env bash` in `java_rules/java/bazel/rules/java_stub_template.txt` (I kinda wish Nix would just put `/usr/bin/env` into the sandbox...), but in the end I got the repo cache stage to finish.

However new problem: The final stage now tries to access the network:
```
idea-oss-2026.1.tar.gz> Extracting Bazel installation...
idea-oss-2026.1.tar.gz> OpenJDK 64-Bit Server VM warning: Options -Xverify:none and -noverify were deprecated in JDK 13 and will likely be removed in a future release.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:linux'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:macos'.
idea-oss-2026.1.tar.gz> INFO: Invocation ID: 7ebee4cd-d951-4741-bc06-9645b767f1bf
idea-oss-2026.1.tar.gz> Computing main repo mapping:
idea-oss-2026.1.tar.gz>     Fetching repository @@rules_kotlin+; starting
idea-oss-2026.1.tar.gz>     Fetching ...otlin+; Extracting 30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zi\
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:linux'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/common.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:macos'.
idea-oss-2026.1.tar.gz> Computing main repo mapping:
idea-oss-2026.1.tar.gz>     Fetching repository @@rules_python+; starting
idea-oss-2026.1.tar.gz>     Fetching repository @@protobuf+; starting
idea-oss-2026.1.tar.gz>     Fetching repository @@rules_android+; starting
idea-oss-2026.1.tar.gz>     Fetching ...6/external/rules_python+; Extracting rules_python-1.7.0.tar.gz
idea-oss-2026.1.tar.gz>     Fetching ...xternal/rules_android+; Extracting rules_android-v0.7.1.tar.gz
idea-oss-2026.1.tar.gz>     Fetching ...28f6/external/protobuf+; Extracting protobuf-33.4.bazel.tar.gz
idea-oss-2026.1.tar.gz> Computing main repo mapping:
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> Starting local Bazel server (8.4.2-jb_20251027_92- (@non-git)) and connecting to it...
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:linux'.
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:macos'.
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> Computing main repo mapping:
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> WARNING: Download from https://cache-redirector.jetbrains.com/github.com/JetBrains/rules_kotlin/archive/30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zip failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: cache-redirector.jetbrains.com
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> INFO: Repository rules_kotlin+ instantiated at:
idea-oss-2026.1.tar.gz>   <builtin>: in <toplevel>
idea-oss-2026.1.tar.gz> Repository rule http_archive defined at:
idea-oss-2026.1.tar.gz>   /build/tmp.bcwHGxj8EP/.cache/bazel/_bazel_nixbld/9461a9b7f275d10647c1ae24463e9f63/external/bazel_tools/tools/build_defs/repo/http.bzl:431:31: in <toplevel>
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> ERROR: Error computing the main repository mapping: Error accessing registry https://bcr.bazel.build/: Failed to fetch registry file https://bcr.bazel.build/modules/rules_python/1.7.0/MODULE.bazel: Unknown host: bcr.bazel.build
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> INFO: Repository +jps_dynamic_deps_community_extension+jps_dynamic_deps_community instantiated at:
idea-oss-2026.1.tar.gz>   <builtin>: in <toplevel>
idea-oss-2026.1.tar.gz> Repository rule targets_repo defined at:
idea-oss-2026.1.tar.gz>   /build/intellij-community-source/build/jps_dynamic_deps_community.bzl:133:31: in <toplevel>
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz>     currently loading: build
idea-oss-2026.1.tar.gz> ERROR: /build/intellij-community-source/build/jps_dynamic_deps_community.bzl:88:13: An error occurred during the fetch of repository '+jps_dynamic_deps_community_extension+jps_dynamic_deps_community':
idea-oss-2026.1.tar.gz>    Traceback (most recent call last):
idea-oss-2026.1.tar.gz> 	File "/build/intellij-community-source/build/jps_dynamic_deps_community.bzl", line 88, column 13, in _targets_repo_impl
idea-oss-2026.1.tar.gz> 		fail("jps-to-bazel failed (%d): %s" % (res.return_code, res.stderr))
idea-oss-2026.1.tar.gz> Error in fail: jps-to-bazel failed (32): Starting local Bazel server (8.4.2-jb_20251027_92- (@non-git)) and connecting to it...
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:linux'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:macos'.
idea-oss-2026.1.tar.gz> Computing main repo mapping:
idea-oss-2026.1.tar.gz> WARNING: Download from https://cache-redirector.jetbrains.com/github.com/JetBrains/rules_kotlin/archive/30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zip failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: cache-redirector.jetbrains.com
idea-oss-2026.1.tar.gz> INFO: Repository rules_kotlin+ instantiated at:
idea-oss-2026.1.tar.gz>   <builtin>: in <toplevel>
idea-oss-2026.1.tar.gz> Repository rule http_archive defined at:
idea-oss-2026.1.tar.gz>   /build/tmp.bcwHGxj8EP/.cache/bazel/_bazel_nixbld/9461a9b7f275d10647c1ae24463e9f63/external/bazel_tools/tools/build_defs/repo/http.bzl:431:31: in <toplevel>
idea-oss-2026.1.tar.gz> ERROR: Error computing the main repository mapping: Error accessing registry https://bcr.bazel.build/: Failed to fetch registry file https://bcr.bazel.build/modules/rules_python/1.7.0/MODULE.bazel: Unknown host: bcr.bazel.build
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz> WARNING: Target pattern parsing failed.
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz> ERROR: Skipping '//build:i_build_target': no such package '@@+jps_dynamic_deps_community_extension+jps_dynamic_deps_community//': jps-to-bazel failed (32): Starting local Bazel server (8.4.2-jb_20251027_92- (@non-git)) and connecting to it...
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:linux'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:macos'.
idea-oss-2026.1.tar.gz> Computing main repo mapping:
idea-oss-2026.1.tar.gz> WARNING: Download from https://cache-redirector.jetbrains.com/github.com/JetBrains/rules_kotlin/archive/30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zip failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: cache-redirector.jetbrains.com
idea-oss-2026.1.tar.gz> INFO: Repository rules_kotlin+ instantiated at:
idea-oss-2026.1.tar.gz>   <builtin>: in <toplevel>
idea-oss-2026.1.tar.gz> Repository rule http_archive defined at:
idea-oss-2026.1.tar.gz>   /build/tmp.bcwHGxj8EP/.cache/bazel/_bazel_nixbld/9461a9b7f275d10647c1ae24463e9f63/external/bazel_tools/tools/build_defs/repo/http.bzl:431:31: in <toplevel>
idea-oss-2026.1.tar.gz> ERROR: Error computing the main repository mapping: Error accessing registry https://bcr.bazel.build/: Failed to fetch registry file https://bcr.bazel.build/modules/rules_python/1.7.0/MODULE.bazel: Unknown host: bcr.bazel.build
idea-oss-2026.1.tar.gz> Loading: 3 packages loaded
idea-oss-2026.1.tar.gz> ERROR: no such package '@@+jps_dynamic_deps_community_extension+jps_dynamic_deps_community//': jps-to-bazel failed (32): Starting local Bazel server (8.4.2-jb_20251027_92- (@non-git)) and connecting to it...
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:linux'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:windows'.
idea-oss-2026.1.tar.gz> WARNING: while reading option defaults file '/build/intellij-community-source/platform/build-scripts/bazel/.bazelrc':
idea-oss-2026.1.tar.gz>   invalid command name 'startup:macos'.
idea-oss-2026.1.tar.gz> Computing main repo mapping:
idea-oss-2026.1.tar.gz> WARNING: Download from https://cache-redirector.jetbrains.com/github.com/JetBrains/rules_kotlin/archive/30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zip failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: cache-redirector.jetbrains.com
idea-oss-2026.1.tar.gz> INFO: Repository rules_kotlin+ instantiated at:
idea-oss-2026.1.tar.gz>   <builtin>: in <toplevel>
idea-oss-2026.1.tar.gz> Repository rule http_archive defined at:
idea-oss-2026.1.tar.gz>   /build/tmp.bcwHGxj8EP/.cache/bazel/_bazel_nixbld/9461a9b7f275d10647c1ae24463e9f63/external/bazel_tools/tools/build_defs/repo/http.bzl:431:31: in <toplevel>
idea-oss-2026.1.tar.gz> ERROR: Error computing the main repository mapping: Error accessing registry https://bcr.bazel.build/: Failed to fetch registry file https://bcr.bazel.build/modules/rules_python/1.7.0/MODULE.bazel: Unknown host: bcr.bazel.build
idea-oss-2026.1.tar.gz> Analyzing: 0 targets (3 packages loaded)
idea-oss-2026.1.tar.gz> INFO: Elapsed time: 5.198s
idea-oss-2026.1.tar.gz> Analyzing: 0 targets (3 packages loaded)
idea-oss-2026.1.tar.gz> INFO: 0 processes.
idea-oss-2026.1.tar.gz> Analyzing: 0 targets (3 packages loaded)
idea-oss-2026.1.tar.gz> ERROR: Build did NOT complete successfully
```
I even introduced a new pre-stage for refreshing the lockfile, because I thought that might be an issue, but no....

We are so close!
