From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: support EROFS store image compression
Date: Wed, 11 Nov 2026 21:59:56 +0000
Message-ID: <583821.c6808057113@nixpkgs.nixlore.dev>
In-Reply-To: <583821@nixpkgs.nixlore.dev>
References: <583821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583821#issuecomment-6808057113
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The broader project I'm experimenting with is generating and distributing Nix-based systems as EROFS layers.

Aha! I can see how _that_ would be useful. For this use case, QEMU/VZ seem like examples of image _consumers_: one may want to take the EROFS image elsewhere.

This reminds me of `dockerTools`, which produces images _independently_ of the container runtime that ultimately runs them. A user can load an image locally into docker or podman - or distribute it through a OCI registry. Closer to home, is `image.repart` useful here? It already supports building compressed EROFS store images.

I realize this PR doesn't introduce the coupling, only extends it. Considering your broader project though, would it make sense to expose the EROFS image builder independently, with virtualization modules _consuming_ its interface?

WDYT?
