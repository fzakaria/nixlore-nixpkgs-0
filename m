From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Wed, 09 Dec 2026 15:00:26 +0000
Message-ID: <254299.r6262820263@nixpkgs.nixlore.dev>
In-Reply-To: <254299@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#pullrequestreview-6262820263
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried merging this pull request’s branch into a local copy of Nixpkgs’s `master` branch. I ended up getting errors when I tried to do stuff with the `obj2voxel` package. Here’s how you can reproduce the errors that I got:

1. Create a file named `obj2voxel.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://codeberg.org/JasonYundt/nixpkgs-backup/archive/pr-254299-test-merge.tar.gz";
        sha256 = "14rhab1cq6zf9xx290g7vjw1xidy12j3idi82bppf53wr0hadv7r";
      };
      pkgs = import nixpkgsDirectory { };
    in
    pkgs.obj2voxel
    ```
1. Attempt to build that Nix expression by running this command:

    ```bash
    nix-build -- <path to obj2voxel.nix>
    ```
1. Attempt to evaluate that Nix expression’s `meta.maintainers` attribute by running this command:

    ```bash
    nix-instantiate --eval --strict -- <path to obj2voxel.nix>
    ```
Here’s what happens on my machine when I follow those instructions:

<pre><samp>$ nix-build -- obj2voxel.nix
these 2 derivations will be built:
  /nix/store/87k85g98sizfqlpnmi877lkkjad9hj2l-source.drv
  /nix/store/x2vd29xqbgzvh1gdivzzaywpixspfjlr-obj2voxel-1.3.4.drv
building '/nix/store/87k85g98sizfqlpnmi877lkkjad9hj2l-source.drv'...
exporting https://github.com/Eisenwave/obj2voxel.git (rev v1.3.4) into /nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source
Initialized empty Git repository in /nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/.git/
remote: Enumerating objects: 45, done.
remote: Counting objects: 100% (45/45), done.
remote: Compressing objects: 100% (41/41), done.
remote: Total 45 (delta 0), reused 25 (delta 0), pack-reused 0 (from 0)
Unpacking objects: 100% (45/45), 279.05 KiB | 5.58 MiB/s, done.
From https://github.com/Eisenwave/obj2voxel
 * [new tag]         v1.3.4     -&gt; v1.3.4
Switched to a new branch 'fetchgit'
Submodule 'args' (git@github.com:Taywee/args.git) registered for path 'tayweeargs'
Submodule 'tinyobjloader' (git@github.com:tinyobjloader/tinyobjloader.git) registered for path 'tinyobjloader'
Submodule 'voxel-io' (git@github.com:Eisenwave/voxel-io.git) registered for path 'voxelio'
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tayweeargs'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:Taywee/args.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tayweeargs' failed
Failed to clone 'tayweeargs'. Retry scheduled
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:tinyobjloader/tinyobjloader.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader' failed
Failed to clone 'tinyobjloader'. Retry scheduled
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:Eisenwave/voxel-io.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio' failed
Failed to clone 'voxelio'. Retry scheduled
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tayweeargs'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:Taywee/args.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tayweeargs' failed
Failed to clone 'tayweeargs' a second time, aborting
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:tinyobjloader/tinyobjloader.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader' failed
Failed to clone 'tinyobjloader' a second time, aborting
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:Eisenwave/voxel-io.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio' failed
Failed to clone 'voxelio' a second time, aborting
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tayweeargs'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:Taywee/args.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tayweeargs' failed
Failed to clone 'tayweeargs'. Retry scheduled
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:tinyobjloader/tinyobjloader.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader' failed
Failed to clone 'tinyobjloader'. Retry scheduled
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:Eisenwave/voxel-io.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio' failed
Failed to clone 'voxelio'. Retry scheduled
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:Eisenwave/voxel-io.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio' failed
Failed to clone 'voxelio' a second time, aborting
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tayweeargs'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:Taywee/args.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tayweeargs' failed
Failed to clone 'tayweeargs' a second time, aborting
Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
fatal: clone of 'git@github.com:tinyobjloader/tinyobjloader.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader' failed
Failed to clone 'tinyobjloader' a second time, aborting
error: Cannot build '/nix/store/87k85g98sizfqlpnmi877lkkjad9hj2l-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source
       Last 25 log lines:
       &gt; Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader'...
       &gt; error: cannot run ssh: No such file or directory
       &gt; fatal: unable to fork
       &gt; fatal: clone of 'git@github.com:tinyobjloader/tinyobjloader.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader' failed
       &gt; Failed to clone 'tinyobjloader'. Retry scheduled
       &gt; Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio'...
       &gt; error: cannot run ssh: No such file or directory
       &gt; fatal: unable to fork
       &gt; fatal: clone of 'git@github.com:Eisenwave/voxel-io.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio' failed
       &gt; Failed to clone 'voxelio'. Retry scheduled
       &gt; Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio'...
       &gt; error: cannot run ssh: No such file or directory
       &gt; fatal: unable to fork
       &gt; fatal: clone of 'git@github.com:Eisenwave/voxel-io.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/voxelio' failed
       &gt; Failed to clone 'voxelio' a second time, aborting
       &gt; Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tayweeargs'...
       &gt; error: cannot run ssh: No such file or directory
       &gt; fatal: unable to fork
       &gt; fatal: clone of 'git@github.com:Taywee/args.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tayweeargs' failed
       &gt; Failed to clone 'tayweeargs' a second time, aborting
       &gt; Cloning into '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader'...
       &gt; error: cannot run ssh: No such file or directory
       &gt; fatal: unable to fork
       &gt; fatal: clone of 'git@github.com:tinyobjloader/tinyobjloader.git' into submodule path '/nix/store/9dsz8ndz1jk2d0jda5rwai88dpv1gwl1-source/tinyobjloader' failed
       &gt; Failed to clone 'tinyobjloader' a second time, aborting
       For full logs, run:
         nix-store -l /nix/store/87k85g98sizfqlpnmi877lkkjad9hj2l-source.drv
error: Cannot build '/nix/store/x2vd29xqbgzvh1gdivzzaywpixspfjlr-obj2voxel-1.3.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rkdzqf8xqpp9d5p3kx9bm995brp04i3i-obj2voxel-1.3.4
$ nix-instantiate --eval --strict -- obj2voxel.nix
error:
       … while evaluating the attribute 'meta'
         at /nix/store/h668l1hgvd6p7511l215265waz2gi1i6-source/pkgs/stdenv/generic/make-derivation.nix:1064:17:
         1063|         inherit passthru overrideAttrs;
         1064|         inherit meta;
             |                 ^
         1065|       }

       … while evaluating the attribute 'maintainers'
         at /nix/store/h668l1hgvd6p7511l215265waz2gi1i6-source/pkgs/stdenv/generic/check-meta.nix:527:7:
          526|       # if you add a new maintainer or team attribute please ensure that this expectation is still met.
          527|       maintainers = unique (
             |       ^
          528|         attrs.meta.maintainers or [ ] ++ concatMap (team: team.members or [ ]) attrs.meta.teams or [ ]

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'gm6k' missing
       at /nix/store/h668l1hgvd6p7511l215265waz2gi1i6-source/pkgs/by-name/ob/obj2voxel/package.nix:72:21:
           71|     platforms = platforms.unix;
           72|     maintainers = [ maintainers.gm6k ];
             |                     ^
           73|   };
$ </samp></pre>
