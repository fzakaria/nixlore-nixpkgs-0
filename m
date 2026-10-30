From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noctalia: using system libraries
Date: Fri, 30 Oct 2026 17:51:08 +0000
Message-ID: <581061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581061
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there,

noctalia has a new meson flag in v5.4.1, which allows using system packages instead of vendored versions.
https://noctalia.dev/changelogs/v5.4.1

> Optional -Dsystem_libraries=true build mode for system-provided Wuffs, Luau, fzy, and Material Color Utilities instead of vendored copies

I was curios and wanted to see if we had those in nixpkgs.
## Wuffs 
Is currently on version 0.3 in the nixpkgs. 0.4 is upstream in alpha state, and noctalia needs 0.4.

## fzy
Is in the nixpkgs, but currently does not export the dev version (only binaries) => missing header file for noctalia

## Material Color Utilities
The cpp version of this is missing completely in the nixpkgs.

## Luau
Is in the nixpkgs, but I could not test that one yet, since the previous step failed.

## Patch

Here the (quick and dirty) patch for the first two. The last package needs to be created from scratch and also does not have a makefile available upstream, as far as I could see.

[noctalia.patch](https://github.com/user-attachments/files/34194825/noctalia.patch)

Just wanted to report my findings, in case you want to use the new option and use the system packages :)

@samiser @pyrox0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581061
