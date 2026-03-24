From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Tue, 24 Mar 2026 08:15:47 +0000
Message-ID: <494583.rc2979786163@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc2972440161@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc2972440161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2979786163
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
> @@ -0,0 +1,27 @@
> +{ lib, pkgs }:
> +
> +lib.makeScope pkgs.newScope (self: {

That is a really useful summary, thank you so much.

So I've been prodding at *nixpkgs* for a bit and found some bits of information.
First, *mpv* uses scopes in the way this PR does at time of writing, however those are scripts, so cross compilation isn't a thing I guess.
Second, *CUDA* uses some magic in similar ways.
What I've gathered about [*CUDA*; it does use `.extend`](https://github.com/NixOS/nixpkgs/blob/6c9a78c09ff4d6c21d0319114873508a6ec01655/pkgs/development/cuda-modules/default.nix#L49) with similar concerns in the comments as I expected.

There are a _lot_ of implications on using *extend* but just for the heck of it [I threw a version of this PR using *extend* onto a branch](https://github.com/benaryorg/nixpkgs/blob/ceph-20_b/pkgs/by-name/ce/ceph/scope.nix) and will be testing cross compilation on that.
Nice things about extend are that packages can actually be overriden since there is a *prev* set, which makes for writing things more concisely, however since all of that (by design) propagates to every dependency a lot of things start to rebuild unnecessarily when changing *boost* or *python312* (actually the latter one is kinda fine).
The new scope without splicing completely avoids this by not even having *prev* and thus being a single fix-point on top of a non-reinstantiated nixpkgs, which is kind of what we want.

So making the splicing work without *extends* is kind of the thing we most likely want to do, but even with that I'm still running in compilation errors of dependencies, so I dunno really.
I agree with your initial assessment of "we can just move on and maybe look at this after this PR is merged".

*Edit* and editor's note in a way The above part of the comment was written like 12h ago, before your last comment. I just didn't hit enter at the time since things were still building (compilation failed a short while later).

Since you seem to have some logs and probably some potential partial patches that make some things pass, would you want to open an issue for that with some of the info (so it's at least documented)?
Meanwhile I'll push the *applyPatches* change so we can get this PR rolling again.
