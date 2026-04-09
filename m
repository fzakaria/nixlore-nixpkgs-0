From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Thu, 09 Apr 2026 14:38:31 +0000
Message-ID: <506152.c4215096379@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4215096379
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That didn't change anything. It was still trying to download. However the reason for that is that JetBrains calls a bazel sub-process during the build, so I needed to pass the registry flags & repoCache, that works, but now the next road block:
```
idea-oss-2026.1.tar.gz> ERROR: no such package '@@+jps_dynamic_deps_community_extension+jps_dynamic_deps_community//': jps-to-bazel failed (37): Starting local Bazel server (8.4.2-jb_20251027_92- (@non-git)) and connecting to it...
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
idea-oss-2026.1.tar.gz>   /build/tmp.EM80C7PMbg/.cache/bazel/_bazel_nixbld/9461a9b7f275d10647c1ae24463e9f63/external/bazel_tools/tools/build_defs/repo/http.bzl:431:31: in <toplevel>
idea-oss-2026.1.tar.gz> ERROR: /build/tmp.EM80C7PMbg/.cache/bazel/_bazel_nixbld/9461a9b7f275d10647c1ae24463e9f63/external/bazel_tools/tools/build_defs/repo/http.bzl:155:45: An error occurred during the fetch of repository 'rules_kotlin+':
idea-oss-2026.1.tar.gz>    Traceback (most recent call last):
idea-oss-2026.1.tar.gz> 	File "/build/tmp.EM80C7PMbg/.cache/bazel/_bazel_nixbld/9461a9b7f275d10647c1ae24463e9f63/external/bazel_tools/tools/build_defs/repo/http.bzl", line 155, column 45, in _http_archive_impl
idea-oss-2026.1.tar.gz> 		download_info = ctx.download_and_extract(
idea-oss-2026.1.tar.gz> Error in download_and_extract: java.io.IOException: Error downloading [https://cache-redirector.jetbrains.com/github.com/JetBrains/rules_kotlin/archive/30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zip] to /build/tmp.EM80C7PMbg/.cache/bazel/_bazel_nixbld/9461a9b7f275d10647c1ae24463e9f63/external/rules_kotlin+/temp8007875899822724551/30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zip: Unknown host: cache-redirector.jetbrains.com
idea-oss-2026.1.tar.gz> ERROR: Error computing the main repository mapping: error during computation of main repo mapping: java.io.IOException: Error downloading [https://cache-redirector.jetbrains.com/github.com/JetBrains/rules_kotlin/archive/30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zip] to /build/tmp.EM80C7PMbg/.cache/bazel/_bazel_nixbld/9461a9b7f275d10647c1ae24463e9f63/external/rules_kotlin+/temp8007875899822724551/30e89b8f9a246952e14eb6f56c2265a46bf4dc54.zip: Unknown host: cache-redirector.jetbrains.com
```
will continue later.
