From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 21 Aug 2026 16:17:50 +0000
Message-ID: <543078.rc3831858162@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc3738050025@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc3738050025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3831858162
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
> @@ -1,19 +1,44 @@
> -{ lib, ... }:
> +{ config, lib, ... }:
>  
> +let
> +  isHeadless = config.boot.isNspawnContainer;

> Is it possible to do so on all platforms that currently work with interactive driver? I'm afraid the answer may actually be no - without major rework: by definition, you can't run nspawn locally on top of MacOS kernel (at least not without some virtualization mechanism).

But that's inherently out of scope when we're looking at the graphical debugging part since it's the lower layer being incompatible already, no?

> Is it generally possible to throw a leg into nspawn container to see its headless X11?

For me that'd be a prerequisite for this to be mergeable, because I don't want to downgrade the debuggability of running tests.

> translate if/when we move to Wayland

Not sure how the other maintainers see it, but I'd also be open to introduce Wayland, support both backends and keep X (as de-facto deprecated technology, given the pushes of major desktop envs) for VMs only.
