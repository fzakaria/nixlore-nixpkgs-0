From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Tue, 09 Jun 2026 13:43:08 +0000
Message-ID: <529095.c4660375469@nixpkgs.nixlore.dev>
In-Reply-To: <529095@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095#issuecomment-4660375469
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really want to say I very much appreciate this dialog and I'm sure this has been a frustrating experience. I'm not trying to sideline your contribution (actually I very much appreciate it) or your ideas. Here's my view on the current conversation topics.

## Current project using tinygo

> https://github.com/NixOS/nixpkgs/blob/4911739d603f282332f10383f19decdb29b8d08e/pkgs/by-name/go/go-away/package.nix that's also where I got the export HOME=$(mktemp -d) from

That project: https://git.gammaspectra.live/git/go-away uses tinygo via `//go:generate` [directives](https://git.gammaspectra.live/git/go-away/src/branch/master/embed/challenge/js-pow-sha256/runtime/runtime.go#L13-L16) but still uses std go to build the project, so I think these are fundamentally different from the change in this PR.

## mtkemp note

`mktemp` is fine as a pattern I'm just more concerned about why tinygo even needs a $HOME in the first place. But that's beside the point.

## size concerns

> I briefly checked what optimizations are available for standard Go, but I was only able to shave off ~200 KiB, so in total ~900 KiB total size. tinygo is still the winner.

> I think we just have different views here. My goal is to provide an optimized plugin, with the smallest file size possible

This is what I keep coming back to, why is it so important? What is driving this goal, is it just in search of smaller binaries is that the only goal here (that's what it feels like but that doesn't seem critical based on the size we're saving).

## compatibility with stdgo

> and all those plugins seem to be working fine without any issues

Yes tinygo is compatible with stdgo so I would expect them to work without issues. I've already seen one period where navidrome updated go but tinygo hadn't been updated[^1] (link is pinned to comment but is general convo in that channel) and so plugins had to build with an older version of navidrome[^2] until tinygo had updated to be compatible with the newer version of go. When (not if) this happens again, we must then only update the navidrome package once tinygo has updated to be compatible with navidrome's version of golang. The dependency chain becomes wholly dependent on the tinygo team updating the project to the version of go that navidrome supports (and deluan stays on the tip of the releases). The tinygo team is dedicated and capable, but in the case of security updates coupled with a golang update (every release just picks the latest go so this is reality not theory) we now need to do one of the following:
1. break plugins
2. add an older source to the go builder for all the plugins
3. switch to go std anyways
4. just not update navidrome until tinygo is updated to be able to address security vulns.

The navidrome team isn't concerned with (nor should they really be) making sure that plugins are always built with the current version of the navidrome source, the plugins, once built, have a stable API and are compatible with current versions of navidrome.

## other optimizations

> I think the other optimizations are also worth it (especially json & zip minification, since they're basically free).

I'm happy to accept those they aren't a maintenance burden and are compatible.

## Summary

Again thank you, this is an important discussion and I want you to feel heard and that I'm engaging with your contribution. I have serious concerns about the maintainability and future compatibility for the way nixpkgs speicifcally builds navidrome plugins (and navidrome itself) by switching to tinygo for the benefit of a few MB with similar performance. To be honest I originally wrote the plugin infrastructure to use tinygo but these concerns I've outlined above are what put me back on std go. I hope this experience doesn't turn you off to contributing here.

I'm still open to being convinced that tinygo is the right choice, but I think I need more than the currently described benefits to push me over the edge.


[^1]: https://discord.com/channels/671335427726114836/704303730660737113/1486552401484845184
[^2]: https://discord.com/channels/671335427726114836/704303730660737113/1492292437412941835
