From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.parse: Default glibc ppc64 to ELFv1 ABI
Date: Sat, 25 Oct 2025 13:10:40 +0000
Message-ID: <451088.c3446687712@nixpkgs.nixlore.dev>
In-Reply-To: <451088@nixpkgs.nixlore.dev>
References: <451088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451088#issuecomment-3446687712
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't _think_ there was ever anyone actually running a full NixOS system on ppc64 with glibc ELFv2
> 
> I do! I deploy NixOS images for ppc62be-elfv2 for work, and this is something that I'll have to keep maintaining. I've pushed some PRs here and there where I could to fix ELFv2 builds.
> 
> […]
> 
> In my case, I'm cross-compiling to ppc62be-elfv2, […]

Ah, interesting… I kinda gave up on glibc ELFv2 for on-hardware bootstrapping & building because it's kinda hacky & patch-heavy to get working in some parts, and very crucial development stuff like `valgrind` is just completely broken in Nixpkgs, so it would need `lib.meta.availableOn` checks in lots of places to build stuff natively & with tests enabled… But if you're deploying cross-compiled system closures, then it might work fine or be less of an issue?

I *hope* this doesn't hinder your work in any way. You should still be able to specify glibc ELFv2 via `powerpc64-unknown-linux-gnuabielfv2` or the `ppc64-elfv2` example.

> Don't hesitate to ping me for such issues, but I might be slow to respond…

I'll mostly be focusing on glibc ELFv1, and *maybe* small bits of `pkgsStatic` stuff that needs to use musl (ELFv2-only) here and there. Do you wish to only get pinged on ppc64 ELFv2 stuff, or POWER in general (32 or 64, BE or LE)?

> I'm sorry I'm late to the party, but I think this PR might have benefited from a message in the release notes, since it is a breaking change.

Ah, good idea! Will make a PR and ping you on that.
