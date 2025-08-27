From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Wed, 27 Aug 2025 13:41:30 +0000
Message-ID: <427145.c3228261178@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3228261178
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have experience with it, but these should be good tools for analyzing such situations: https://gitlab.com/K900/nix-drv-index/

Thanks for the link. I have not looked into that, yet, but I have some other numbers:

A simple change to `pandoc` gives me these rebuilds: linux 15249, darwin 8449

Edit: To clarify, that was a blank line in `postInstall` in the `pandoc` package. This means, these rebuilds are from the top-level `pandoc` attribute, and not via other haskell packages, where a lot of them depend on pandoc, too.

Edit: The biggest chunk of these comes via:
- `flac`: Rebuild: linux 13817, darwin 7729 
- `gssdp_1_6`: Rebuild: linux 4822, darwin 11
- `nuspell` and `rdma-core` together are 1k for linux, as well
