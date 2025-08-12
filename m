From: "adeci" <adeci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: add root directory ownership check
Date: Tue, 12 Aug 2025 17:19:58 +0000
Message-ID: <432399.c3180285385@nixpkgs.nixlore.dev>
In-Reply-To: <432399@nixpkgs.nixlore.dev>
References: <432399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432399#issuecomment-3180285385
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This blocks the `nixos-unstable` channel now. See: https://hydra.nixos.org/build/304944627/nixlog/12/tail
> 
> Reproduce locally e.g. by `nix-build nixos/release.nix -A amazonImage.x86_64-linux`

ah! sorry, this ownership check doesn't take build sandboxes into account. It runs for regular users installing NixOS, but SHOULD be skipped when building images in Hydra or other build sandboxes where everything legitimately runs as nixbld.

I think the correct way to go about this would actually be to check for `$NIX_BUILD_TOP` and then skip this test if we are inside a build sandbox. Looking into it now.
