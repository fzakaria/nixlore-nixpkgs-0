From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Thu, 09 Apr 2026 15:30:22 +0000
Message-ID: <506152.c4215447100@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4215447100
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't, it's not part of the top-level BUILD.bazel. I can try building it completely separately later if I really need to ( I really hope not ). I gave just providing the archive override via `file://` really quick a try, that works, however now I'm really confused whats happening:
```
idea-oss-2026.1.tar.gz>   invalid command name 'startup:macos'.
idea-oss-2026.1.tar.gz> INFO: Invocation ID: 17ccf8b0-d898-4012-951d-e80619ee10b0
idea-oss-2026.1.tar.gz> INFO: Repository rules_kotlin+ instantiated at:
idea-oss-2026.1.tar.gz>   <builtin>: in <toplevel>
idea-oss-2026.1.tar.gz> Repository rule http_archive defined at:
idea-oss-2026.1.tar.gz>   /build/tmp.06mLzJeVBr/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/bazel_tools/tools/build_defs/repo/http.bzl:431:31: in <toplevel>
idea-oss-2026.1.tar.gz> Computing main repo mapping:
idea-oss-2026.1.tar.gz> ERROR: /build/tmp.06mLzJeVBr/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/bazel_tools/tools/build_defs/repo/http.bzl:155:45: An error occurred during the fetch of repository 'rules_kotlin+':
idea-oss-2026.1.tar.gz>    Traceback (most recent call last):
idea-oss-2026.1.tar.gz> 	File "/build/tmp.06mLzJeVBr/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/bazel_tools/tools/build_defs/repo/http.bzl", line 155, column 45, in _http_archive_impl
idea-oss-2026.1.tar.gz> 		download_info = ctx.download_and_extract(
idea-oss-2026.1.tar.gz> Error in download_and_extract: com.google.devtools.build.lib.unix.FilePermissionException: /build/intellij-community-source/repo_cache/content_addressable/sha256/45a8f73fd663df02dfd2925cf7be02a03b075dd14f8b473dd454feeaa28e54d0/id-1e446e60788184d930e61524fd35d74a9e8966ed6d622776fd3dba2e6e179245 (Operation not permitted)
idea-oss-2026.1.tar.gz> ERROR: Error computing the main repository mapping: error during computation of main repo mapping: com.google.devtools.build.lib.unix.FilePermissionException: /build/intellij-community-source/repo_cache/content_addressable/sha256/45a8f73fd663df02dfd2925cf7be02a03b075dd14f8b473dd454feeaa28e54d0/id-1e446e60788184d930e61524fd35d74a9e8966ed6d622776fd3dba2e6e179245 (Operation not permitted)
```
I stepped into a shell via `breakpointHook`, that file exists, it can't be written to of course - is it trying to write to it? Why? :( - it's also empty.

(that's in the top-level build)
