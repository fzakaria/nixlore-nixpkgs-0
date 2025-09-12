From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: docker-runc
Date: Fri, 12 Sep 2025 12:33:19 +0000
Message-ID: <442275.c3285112872@nixpkgs.nixlore.dev>
In-Reply-To: <442275@nixpkgs.nixlore.dev>
References: <442275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442275#issuecomment-3285112872
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the two commits you mentioned:
```
      > make: /nix/store/n6gg1zvcmm8q8357dpfkpsnzhc4xcks5-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
       > go build -trimpath   -tags "seccomp" -ldflags "-X main.gitCommit= -X main.version= " -o runc .
       > make: /nix/store/n6gg1zvcmm8q8357dpfkpsnzhc4xcks5-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
       > make: *** [Makefile:77: runc-bin] Error 127
       For full logs, run:
         nix log /nix/store/q57vfn5qk5qz2d5d2dma5kj2572b2bgz-docker-runc-aarch64-unknown-linux-gnu-28.3.3.drv
error (ignored): error: cannot unlink "/tmp/nix-build-liburcu-aarch64-unknown-linux-gnu-0.15.3.drv-1/build/userspace-rcu-0.15.3": Directory not empty
error: 1 dependencies of derivation '/nix/store/mm7x7p7qdc74jknnmq2lkd61km3hphfk-docker-aarch64-unknown-linux-gnu-28.3.3.drv' failed to build
❯
❯ git bisect bad
e49f1ccdf2ae5a8903d9fb7797fe73bd8de90785 is the first bad commit
commit e49f1ccdf2ae5a8903d9fb7797fe73bd8de90785 (HEAD)
Author: Guanran Wang <guanran928@outlook.com>
Date:   Thu Sep 4 21:46:08 2025 +0800

    pocket-id: 1.9.1 -> 1.10.0
    
    Changelog: https://github.com/pocket-id/pocket-id/releases/tag/v1.10.0

 pkgs/by-name/po/pocket-id/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
```
But I doubt this commit is the one introducing the issue.

Therefore, I tried to build your first commit:
```
❯ git checkout 8eb28adfa3dc4de28e792e3bf49fcf9007ca8ac9
Note: switching to '8eb28adfa3dc4de28e792e3bf49fcf9007ca8ac9'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

HEAD is now at 8eb28adfa3dc windsurf: 1.12.3 -> 1.12.4 (#440215)
❯
❯ nix build .#pkgsCross.aarch64-multiplatform.docker
error: builder for '/nix/store/q57vfn5qk5qz2d5d2dma5kj2572b2bgz-docker-runc-aarch64-unknown-linux-gnu-28.3.3.drv' failed with exit code 2;
       last 32 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/lmd3dxv11l4ng65gg8wdflma4xyvg3y5-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > patching script interpreter paths in .
       > ./tests/rootless.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./tests/integration/helpers.bash: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./tests/integration/get-images.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./tests/integration/bootstrap-get-images.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./tests/fuzzing/oss_fuzz_build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./tests/cmd/seccompagent/gen-seccomp-example-cfg.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./script/setup_host_fedora.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./script/seccomp.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./script/release_sign.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./script/release_build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./script/prepare-cgroup-v2.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./script/keyring_validate.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./script/keyring_addkey.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./script/check-config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > ./man/md2man-all.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash"
       > make: /nix/store/n6gg1zvcmm8q8357dpfkpsnzhc4xcks5-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
       > make: /nix/store/n6gg1zvcmm8q8357dpfkpsnzhc4xcks5-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
       > make: /nix/store/n6gg1zvcmm8q8357dpfkpsnzhc4xcks5-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
       > make: /nix/store/n6gg1zvcmm8q8357dpfkpsnzhc4xcks5-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
       > make: /nix/store/n6gg1zvcmm8q8357dpfkpsnzhc4xcks5-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
       > go build -trimpath   -tags "seccomp" -ldflags "-X main.gitCommit= -X main.version= " -o runc .
       > make: /nix/store/n6gg1zvcmm8q8357dpfkpsnzhc4xcks5-bash-aarch64-unknown-linux-gnu-5.3p3/bin/bash: No such file or directory
       > make: *** [Makefile:77: runc-bin] Error 127
       For full logs, run:
         nix log /nix/store/q57vfn5qk5qz2d5d2dma5kj2572b2bgz-docker-runc-aarch64-unknown-linux-gnu-28.3.3.drv
error (ignored): error: cannot unlink "/tmp/nix-build-docker-containerd-aarch64-unknown-linux-gnu-28.3.3.drv-3/build": Directory not empty
error: 1 dependencies of derivation '/nix/store/mm7x7p7qdc74jknnmq2lkd61km3hphfk-docker-aarch64-unknown-linux-gnu-28.3.3.drv' failed to build

nixpkgs [w a | (empty) (no description) r-updates*] took 14s 
❯ 
```
I guess the commit you mentioned is not a good commit.
