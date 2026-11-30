From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] iocaine: 3.5.1 -> 3.6.0; nam-shub-of-enki: 0-unstable-2026-08-16 -> 0-unstable-2026-11-13
Date: Mon, 30 Nov 2026 00:11:59 +0000
Message-ID: <594673.rc4733857837@nixpkgs.nixlore.dev>
In-Reply-To: <594673.rc4733731065@nixpkgs.nixlore.dev>
References: <594673@nixpkgs.nixlore.dev> <594673.rc4733731065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594673#discussion_r4733857837
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nam-shub-of-enki/pgpgpg.nix b/pkgs/by-name/na/nam-shub-of-enki/pgpgpg.nix

> Shouldn't this be a separate package instead?

This is a dependency specific to nsoe, see the readme on https://git.madhouse-project.org/algernon/pgpgpg

> This is a small tool to tangle out the Roto code from Nam-Shub of Enki, without having to use Emacs.

... so I don't see any reason why someone else would want to use or depend on this. We could just as well add this directly to the nsoe package.nix, shouldn't really matter. 

> overriding this is going to be difficult

If we really want this to be overridable, we could indeed just move this into the package.nix, inside the main derivation, use `finalAttrs.pgpgpg` to access it and make it overridable via `overrideAttrs` this way, like we do in some other packages as well. I'm just not convinced why we should make this a top-level package directly in pkgs/by-name. 

> and as far as I can tell this isn't a source build?

Sorry, I'm not sure what exactly you mean by that, could you please clarify? pgpgpg does build from source (it's just a simple rust program), though I guess that's not what you're asking?
