From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Fri, 10 Apr 2026 22:35:32 +0000
Message-ID: <506152.c4227162222@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4227162222
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried that out real quick and it worked, the repoCache builds successfully again. But still the same issue about missing files.

I think we are running into https://github.com/bazelbuild/bazel/issues/13847 - However that is supposedely fixed and while passing `--force` to fetch works (which is strange since it shouldn't be possible to pass multiple fetch options but oh well, I'm not complaining) and generates a different output, it still can't find some of the repos:

```
idea-oss-2026.1.tar.gz> INFO: Invocation ID: a3b383aa-d2a3-4bd0-ae5b-f784495b8052
idea-oss-2026.1.tar.gz> ERROR: Error computing the main repository mapping: error during computation of main repo mapping: to fix, run
idea-oss-2026.1.tar.gz> 	bazel fetch //...
idea-oss-2026.1.tar.gz> External repository @@bazel_tools not found and fetching repositories is disabled.
```
(flips between that, `rules_jvm+` and some others) on every build.

If I disable `--nofetch` in the build step we are just getting this output again: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4215447100
