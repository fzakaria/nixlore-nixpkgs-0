From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: 24.04.2 -> 25.04.8, fix bash path in shellPath() for trace wrapper
Date: Wed, 15 Oct 2025 15:01:20 +0000
Message-ID: <451971.c3406900144@nixpkgs.nixlore.dev>
In-Reply-To: <451971@nixpkgs.nixlore.dev>
References: <451971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451971#issuecomment-3406900144
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Local Darwin Build Test Results

I've tested the build locally on `aarch64-darwin` using `nixpkgs-review`and it builds successfully:

```bash
❯ nix run nixpkgs#nixpkgs-review -- pr 451971 --build-args="--option sandbox true"
-> Fetching eval results from GitHub actions
-> Successfully fetched rebuilds: no local evaluation needed
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs --depth=1 master:refs/nixpkgs-review/0 pull/451971/merge:refs/nixpkgs-review/1
remote: Enumerating objects: 19, done.
remote: Counting objects: 100% (19/19), done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 10 (delta 8), reused 2 (delta 0), pack-reused 0 (from 0)
Unpacking objects: 100% (10/10), 24.47 KiB | 1.29 MiB/s, done.
$ git worktree add /Users/seungwon/.cache/nixpkgs-review/pr-451971/nixpkgs 62a3edc6c95bd550f7e93beee323f64b3db348d9
Preparing worktree (detached HEAD 62a3edc6c95b)
Updating files: 100% (49261/49261), done.
HEAD is now at 62a3edc6c95b Merge a8eec482bc3de64c7c4463d88cdd7b3227bcf12f into 8a41f2d9a20000f9be2c634c273cee915ebf309d

$ nom build --file /nix/store/prbk0jmarn5jdmi4islgq18cfivb6lm9-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/seungwon/.cache/nixpkgs-review/pr-451971/nixpkgs nixpkgs-overlays=/var/folders/yv/spth5q7163jdff5gxmb889lm0000gn/T/tmp.vQvfSwnOOv/tmpvzrutloe' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/seungwon/.cache/nixpkgs-review/pr-451971/nixpkgs --argstr nixpkgs-config-path /var/folders/yv/spth5q7163jdff5gxmb889lm0000gn/T/tmp.vQvfSwnOOv/tmp2yz13e4u.nix --argstr attrs-path /Users/seungwon/.cache/nixpkgs-review/pr-451971/attrs.nix --option sandbox true
Finished at 23:53:51 after 1s

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/451971
--------- Report for 'aarch64-darwin' ---------
2 packages built:
nextflow nf-test

Logs can be found under:
/Users/seungwon/.cache/nixpkgs-review/pr-451971/logs


$ /Users/seungwon/.nix-profile/bin/nom-shell --argstr local-system aarch64-darwin --argstr nixpkgs-path /Users/seungwon/.cache/nixpkgs-review/pr-451971/nixpkgs --argstr nixpkgs-config-path /var/folders/yv/spth5q7163jdff5gxmb889lm0000gn/T/tmp.vQvfSwnOOv/tmp2yz13e4u.nix --argstr attrs-path /Users/seungwon/.cache/nixpkgs-review/pr-451971/attrs.nix --nix-path 'nixpkgs=/Users/seungwon/.cache/nixpkgs-review/pr-451971/nixpkgs nixpkgs-overlays=/var/folders/yv/spth5q7163jdff5gxmb889lm0000gn/T/tmp.vQvfSwnOOv/tmpvzrutloe' /nix/store/prbk0jmarn5jdmi4islgq18cfivb6lm9-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix


[nix-shell:~/.cache/nixpkgs-review/pr-451971]$
```

### Build Output
```
> Task :compile
> Task :nextflow:shadowJar

> Task :packDist
+ Nextflow package `ALL` copied to: /private/tmp/nix-build-nextflow-25.04.8.drv-0/source/build/releases/nextflow-25.04.8-dist


> Task :packOne

+ Nextflow package `ONE` copied to: /private/tmp/nix-build-nextflow-25.04.8.drv-0/source/build/releases/nextflow-25.04.8-one.jar

> Task :pack

[Incubating] Problems report is available at: file:///private/tmp/nix-build-nextflow-25.04.8.drv-0/source/build/reports/problems/problems-report.html

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.3/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 52s
48 actionable tasks: 48 executed
buildPhase completed in 54 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-nextflow-25.04.8.drv-0/ in /nix/store/nd49bw2433bx9f7cdd6712bm626jv9mc-nextflow-25.04.8...
patching script interpreter paths in /nix/store/nd49bw2433bx9f7cdd6712bm626jv9mc-nextflow-25.04.8
/nix/store/nd49bw2433bx9f7cdd6712bm626jv9mc-nextflow-25.04.8/bin/nextflow: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash"
stripping (with command strip and flags -S) in  /nix/store/nd49bw2433bx9f7cdd6712bm626jv9mc-nextflow-25.04.8/bin
```

### Binary Test
```bash
[nix-shell:~/.cache/nixpkgs-review/pr-451971]$ ./results/nextflow-aarch64-darwin/bin/nextflow -v
nextflow version 25.04.8.5956
```
