From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Thu, 09 Apr 2026 17:45:24 +0000
Message-ID: <506152.c4216288553@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4216288553
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like `platform/build-scripts/bazel/jps-to-bazel.cmd` also needs a patch, but after that there's still something going on

ah good catch

> A bit of puzzle is how come that downloader didn't see a cache hit but attempted to download into the same location which has a hit..

Got it, maybe? - I say maybe because its now trying to download more things, but currently repoCache now fails again, see log at the end.
I had to pass `--all` to the `fetch` command instead of a list of targets, added a new flag for that. I also changed the `build` command to pass `--nofetch`, that produces better error messages. I guess it still doesn't entirely explain why it tried to re-download that file, but that's good enough for me. Takes 10 minutes now to build the repo cache, but oh well.

The way Bazel parses options is crazy. If I just tried to add `--all` it complained with `ERROR: Only one fetch option can be provided for fetch command` - which didn't make sense. `--all` IS the only fetch option. If I remove all other arguments except for `--all` and the target it works, however turns out what you are actually supposed to do is just remove the target, then you can keep the other arguments, which makes sense: we want to fetch all. But still, oof.

Pushed that as a new commit for now. I'll clean up the commits later when it's all done.

Build output is now:
```
bazelRepoCache> ERROR: /build/tmp.GyGzXOYDf8/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/rules_python+/python/private/repo_utils.bzl:83:16: An error occurred during the fetch of repository 'rules_python++python+python_3_11_host':
bazelRepoCache>    Traceback (most recent call last):
bazelRepoCache> 	File "/build/tmp.GyGzXOYDf8/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/rules_python+/python/private/toolchains_repo.bzl", line 366, column 31, in _host_compatible_python_repo_impl
bazelRepoCache> 		repo_utils.execute_checked(
bazelRepoCache> 	File "/build/tmp.GyGzXOYDf8/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/rules_python+/python/private/repo_utils.bzl", line 228, column 29, in _execute_checked
bazelRepoCache> 		return _execute_internal(fail_on_error = True, *args, **kwargs)
bazelRepoCache> 	File "/build/tmp.GyGzXOYDf8/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/rules_python+/python/private/repo_utils.bzl", line 157, column 27, in _execute_internal
bazelRepoCache> 		return logger.fail((
bazelRepoCache> 	File "/build/tmp.GyGzXOYDf8/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/rules_python+/python/private/repo_utils.bzl", line 93, column 39, in lambda
bazelRepoCache> 		fail = lambda message_cb: _log(-1, "FAIL", message_cb, fail),
bazelRepoCache> 	File "/build/tmp.GyGzXOYDf8/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/rules_python+/python/private/repo_utils.bzl", line 83, column 16, in _log
bazelRepoCache> 		printer("\nrules_python:{} {}:".format(
bazelRepoCache> Error in fail:
bazelRepoCache> rules_python:host_compatible_python_repo(@@rules_python++python+python_3_11_host) FAIL: repo.execute: CheckHostInterpreter: end: failure:
bazelRepoCache>   command: /build/tmp.GyGzXOYDf8/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/rules_python++python+python_3_11_host/python -I /build/tmp.GyGzXOYDf8/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/rules_python++python+python_3_11_host/python_tester.py
bazelRepoCache>   return code: 1
bazelRepoCache>   working dir: <default: /build/tmp.GyGzXOYDf8/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/rules_python++python+python_3_11_host>
bazelRepoCache>   timeout: <default timeout>
bazelRepoCache>   environment: <default environment>
bazelRepoCache> <stdout empty>
bazelRepoCache> ===== stderr start =====
bazelRepoCache> src/main/tools/process-wrapper-legacy.cc:80: "execvp(/build/tmp.GyGzXOYDf8/.cache/bazel/_bazel_nixbld/2b37c4a5562da7f303ecfde8ac2f28f6/external/rules_python++python+python_3_11_host/python, ...)": No such file or directory
bazelRepoCache> ===== stderr end =====

```
We'll have to override that toolchain as well. I hope this actually brings us further - but no real way to know until we get this built with `--all`.

Mental note for myself: If `--all` works, we can also try and see if we can't just let Bazel have rules_kotlin downloaded again without having to inject it via store path.
