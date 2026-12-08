From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Tue, 08 Dec 2026 21:36:47 +0000
Message-ID: <569968.c7532022042@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-7532022042
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have kinda given up on this. The AI mind virus has irreversibly fucked pnpm to a point where it behaves in bad ways for us.

Back when pacquet (what is now the abomination called pnpm 12) was introduced I was actually quite hopeful that we will finally be able to package pnpm from source and even apply patches to fix small issues we face.

I was so naive back then, as the codebase has been vibe-coded to hell where a simple fix will generate multiple hundreds of lines of code. Changes are merged with little human review and patch versions don't seem to exist anymore. Everything is a feature release. Also the newer versions of pnpm also started managing Python and Cargo dependencies because.... I am not sure actually.

Here is a non exhaustive list of things that have slowed down updates to pnpm:

## Blocker 1: broken NPM scripts; Resolved

A clanker broke NPM scripts on NixOS. In https://github.com/NixOS/nixpkgs/pull/563529 we were unable to upgrade past 12.3.4. Clankers tried to fix an issue where wrappers/shims of NPM scripts could call other NPM scripts when trying to run tools like `dirname` or `sed`. The fix involved finding these binaries in PATH but for some reason this didn't work for Nix. This changes was in https://github.com/pnpm/pnpm/pull/14845.

A different change was then merged with the promise to fix this broken functionality in Nix environments in https://github.com/pnpm/pnpm/pull/14903. If you look at the +800 lines of code you can see that some kind of Bash snippet that calls `command -p` was ~~copy-pasted~~ infered into the codebase supposedly fixing the resolving of these tools under Nix. In some world this was most likely true, but if you are using bash from Nixpkgs, `command -p` [resolves to a likely non existent path](https://github.com/NixOS/nixpkgs/blob/27aaf0097b95baddb9a204cd1f8b53a1146b5f10/pkgs/shells/bash/5.nix#L69-L70). Of course Claude didn't know about this and neither did the maintainers of pnpm so it was just merged even though it did nothing for us.

Some time later this was fixed by a change I haven't found yet.

## Blocker 2: it's trying to bootstrap itself; Resolved

Clankers make pnpm depend on itself at build time. With https://github.com/pnpm/pnpm/commit/8aec5067cc25105d0b11a16d60cc0cdb67ce7309 we needed pnpm to build some JS module that will then be bundled by pnpm. This is easy if you are not reproducible, but hard/annoying if you strive to be. Someone else got annoyed and convinced upstream to include the pre-compiled module in-tree later on. Solving this issue for us

## Blocker 3: Random changes to store behavior; Resolved??

After pnpm 12.15.0 some of the fields used for Git dependencies were changed in the pnpm store database. This is probably great for something but breaks all existing `pnpmDeps` hashes in nixpkgs. I have attempted to "fix" this by removing these fields in our fixup phase in hopes that it will *just* work. Perhaps this is the cause of https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-7519343684

## Blocker 4: Files disappeared from Store; Unresolved.

As I pointed out in https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-7051192960, some Git dependency suddenly lost some random files like `.gitignore`. These files of course still exist in their respective Git repositories but pnpm seems to ignore them now causing another set of store incompatibilities. This is not fixable by us unless we force everyone to regenerate their hashes.

---

To resolve the remaining points we just can't continue with our current approach. I have proposed #531657 but it has not reached many eyes yet. It is a radically different approach to creating FODs for pnpm.

It will not solve this issue very well though as the architectural problems of FODs will still exist. We somehow need to introduce a new pnpm 12 version without breaking existing FODs while still encouraging people to move to a new fetcher. I am not sure if this is possible elegantly without pain to our ecosystem and user base.

Perhaps someone can spend some AI credits to vibe code a fix for GHSA-385w-h9pq-mg7q in 12.9.0 so that we can continue using 12.9.0 for the time being.

I will prepare a PR now that marks pnpm_12 as insecure due to GHSA-385w-h9pq-mg7q. There is nothing we can do right now and it sucks. This is the world that we live in and good software engineering is a luxury now.
