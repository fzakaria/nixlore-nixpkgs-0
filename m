From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npins: remove explicit dependency on nix
Date: Mon, 25 Aug 2025 22:47:23 +0000
Message-ID: <436447.c3221966383@nixpkgs.nixlore.dev>
In-Reply-To: <436447@nixpkgs.nixlore.dev>
References: <436447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436447#issuecomment-3221966383
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if npins depended on a specific Nix implementation, then taking in nix as an input would not be sufficient anyways, so removing the explicit input changes nothing about that. Currently, we have no contract binding the nix attribute to make any guarantees about features or implementation.

I don't think I can really agree here. Right now, `nix` refers to the latest *stable* (deemed by Nixpkgs) version of the reference implementation; by depending on it, packages are naturally implying they have tested against that version. The only time this will be different is when `nix` is being forcibly overridden by an overlay, which is very much unsupported and has had real world consequences in outright breaking packages until they're added to an exception list in http://git.lix.systems/lix-project/nixos-module, etc. I really don't think `nix` should be treated as some generic marker for an implementation, since it explicitly isn't (yet)

And even in reality where npins doesn't depend on a specific implementation, I still very much fail to see why "don't depend on *any* implementation" is a viable route to go. I'm **positive** this will break use cases in the wild. [Here's one](https://github.com/catppuccin/nix/blob/72387df84ad52b0b54b98c3e72a62fa4a510413a/dev/flake.nix#L190-L204) I remember from a project that I and @isabelroses both work on, for example. I know I've used `nix-shell --pure` and `npins` a few times too
