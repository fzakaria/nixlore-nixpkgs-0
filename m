From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: non-deterministic builds
Date: Mon, 25 May 2026 22:00:38 +0000
Message-ID: <524215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524215
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

My custom taskserver overlay builds recently started failing in GitHub Actions while still successfully building locally.  A bit of digging revealed the problem is the builds have stopped being deterministic between e0fb27bfd06bfd3b099a02f4ed3862d6d668abb7 and 00e16e88fac47cb8da7d0ba82fdc6f3e169c3354.

That range includes the update from git 2.53.0 to 2.54.0, which I suspect is the most likely culprit.

### Steps to reproduce

Check out nixpkgs and add the following as `test.nix` in the root of the repository, based on [the overlay I've been using for several months](https://github.com/me-and/nixcfg/blob/8d894e2f7aae3b6a332a2ec80fb05eb6cf214a0e/overlays/taskserver/default.nix):

```nix
{ pkgs ? import ./. { }, lib ? import ./lib }:
let
  gitConfig = {
    url."https://github.com/GothenburgBitFactory/".insteadOf = "https://git.tasktools.org/scm/tm/";
  };
in pkgs.fetchFromGitHub {
  owner = "GothenburgBitFactory";
  repo = "taskserver";
  rev = "333bee7b04adf00d0b68480342eec3a46ef0949f";
  fetchSubmodules = true;
  hash = "sha256-SBL1DWvUKJufd46GW3++kB7F0miw8MW/7vRr4cZsJgw=";
  gitConfigFile = builtins.toFile "gitconfig" (lib.generators.toGitINI gitConfig);
}
```

Run `nix-build test.nix && nix-build --check test.nix`.

With e0fb27bfd06bfd3b099a02f4ed3862d6d668abb7 checked out, this reliably builds successfully. With 00e16e88fac47cb8da7d0ba82fdc6f3e169c3354 checked out, this fails for me with a hash mismatch the majority of the time.

### Expected behaviour

The hashes from fetchgit remain consistent.

### Screenshots

_No response_

### Relevant log output

```console
$ git switch --detach e0fb27bfd06bfd3b099a02f4ed3862d6d668abb7
Previous HEAD position was 00e16e88fac4 staging-next 2026-05-08 (#517946)
HEAD is now at e0fb27bfd06b python3Packages.mysql-connector: 9.6.0 -> 9.7.0 (#515362)

$ nix-build --check test.nix
checking outputs of '/nix/store/a2j8nqpxiy5qdlzhmfxkxzi1k57kjhym-source.drv'...
structuredAttrs is enabled
exporting https://github.com/GothenburgBitFactory/taskserver.git (rev 333bee7b04adf00d0b68480342eec3a46ef0949f) into /nix/store/b9996ih6q24cx4swcw5mc46j2fzgb4qw-source
using GIT_CONFIG_GLOBAL=/nix/store/r4xg9zbz80i1xaxzvwjmqhcjg4865c46-gitconfig
Initialized empty Git repository in /nix/store/b9996ih6q24cx4swcw5mc46j2fzgb4qw-source/.git/
remote: Enumerating objects: 149, done.
remote: Counting objects: 100% (149/149), done.
remote: Compressing objects: 100% (132/132), done.
remote: Total 149 (delta 30), reused 57 (delta 6), pack-reused 0 (from 0)
Receiving objects: 100% (149/149), 174.82 KiB | 9.71 MiB/s, done.
Resolving deltas: 100% (30/30), done.
From https://github.com/GothenburgBitFactory/taskserver
 * branch            333bee7b04adf00d0b68480342eec3a46ef0949f -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'src/libshared' (https://git.tasktools.org/scm/tm/libshared.git) registered for path 'src/libshared'
Cloning into '/nix/store/b9996ih6q24cx4swcw5mc46j2fzgb4qw-source/src/libshared'...
remote: Enumerating objects: 152, done.        
remote: Counting objects: 100% (152/152), done.        
remote: Compressing objects: 100% (112/112), done.        
remote: Total 152 (delta 43), reused 97 (delta 31), pack-reused 0 (from 0)        
Receiving objects: 100% (152/152), 210.99 KiB | 19.18 MiB/s, done.
Resolving deltas: 100% (43/43), done.
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Enumerating objects: 229, done.
remote: Counting objects: 100% (228/228), done.
remote: Compressing objects: 100% (113/113), done.
remote: Total 118 (delta 94), reused 20 (delta 3), pack-reused 0 (from 0)
Receiving objects: 100% (118/118), 49.63 KiB | 7.09 MiB/s, done.
Resolving deltas: 100% (94/94), completed with 87 local objects.
From https://github.com/GothenburgBitFactory/libshared
 * branch            d9ab1cb71e3c24f6e2605747871fbd6cf4f3f2be -> FETCH_HEAD
Submodule path 'src/libshared': checked out 'd9ab1cb71e3c24f6e2605747871fbd6cf4f3f2be'
removing `.git'...
/nix/store/9yqy26qgx1d2kxb3dsr354yilgjc3b9b-source

$ git switch --detach 00e16e88fac47cb8da7d0ba82fdc6f3e169c3354
Previous HEAD position was e0fb27bfd06b python3Packages.mysql-connector: 9.6.0 -> 9.7.0 (#515362)
HEAD is now at 00e16e88fac4 staging-next 2026-05-08 (#517946)

$ nix-build --check test.nix
checking outputs of '/nix/store/87rwrw8np71c6vlb1ki7nydi8i39a4j1-source.drv'...
structuredAttrs is enabled
exporting https://github.com/GothenburgBitFactory/taskserver.git (rev 333bee7b04adf00d0b68480342eec3a46ef0949f) into /nix/store/n8kr0nmp6jivygfv9ymvnn0mzmdxwb21-source
using GIT_CONFIG_GLOBAL=/nix/store/r4xg9zbz80i1xaxzvwjmqhcjg4865c46-gitconfig
Initialized empty Git repository in /nix/store/n8kr0nmp6jivygfv9ymvnn0mzmdxwb21-source/.git/
remote: Enumerating objects: 149, done.
remote: Counting objects: 100% (149/149), done.
remote: Compressing objects: 100% (132/132), done.
remote: Total 149 (delta 30), reused 57 (delta 6), pack-reused 0 (from 0)
Receiving objects: 100% (149/149), 174.82 KiB | 7.60 MiB/s, done.
Resolving deltas: 100% (30/30), done.
From https://github.com/GothenburgBitFactory/taskserver
 * branch            333bee7b04adf00d0b68480342eec3a46ef0949f -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'src/libshared' (https://git.tasktools.org/scm/tm/libshared.git) registered for path 'src/libshared'
Cloning into '/nix/store/n8kr0nmp6jivygfv9ymvnn0mzmdxwb21-source/src/libshared'...
remote: Enumerating objects: 152, done.        
remote: Counting objects: 100% (152/152), done.        
remote: Compressing objects: 100% (112/112), done.        
remote: Total 152 (delta 43), reused 97 (delta 31), pack-reused 0 (from 0)        
Receiving objects: 100% (152/152), 210.99 KiB | 5.27 MiB/s, done.
Resolving deltas: 100% (43/43), done.
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Enumerating objects: 229, done.
remote: Counting objects: 100% (228/228), done.
remote: Compressing objects: 100% (113/113), done.
remote: Total 118 (delta 94), reused 20 (delta 3), pack-reused 0 (from 0)
Receiving objects: 100% (118/118), 49.63 KiB | 3.54 MiB/s, done.
Resolving deltas: 100% (94/94), completed with 87 local objects.
From https://github.com/GothenburgBitFactory/libshared
 * branch            d9ab1cb71e3c24f6e2605747871fbd6cf4f3f2be -> FETCH_HEAD
Submodule path 'src/libshared': checked out 'd9ab1cb71e3c24f6e2605747871fbd6cf4f3f2be'
removing `.git'...
error: hash mismatch in fixed-output derivation '/nix/store/87rwrw8np71c6vlb1ki7nydi8i39a4j1-source.drv':
         specified: sha256-SBL1DWvUKJufd46GW3++kB7F0miw8MW/7vRr4cZsJgw=
            got:    sha256-rIt811RrRnQR/pmJNNiqJct0Ub0vg3gQMHKNVFYglzg=
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.31, NixOS, 26.05 (Yarara), 26.05.20260523.2991645`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/f78lkqnk63pd0kf52zf2wcx35p1nnalr-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524215
