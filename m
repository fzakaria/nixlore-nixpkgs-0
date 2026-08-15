From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 15 Aug 2026 03:24:02 +0000
Message-ID: <543078.rc3788363321@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc3738050025@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc3738050025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3788363321
X-GitHub-Login: booxter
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

I _will_ at least explore the VNC path for X11 on Linux. This sounds like the easiest piece of all of the above. I am vague right now on how this would translate if/when we move to Wayland, but I assume `wayvnc` could be bent in a similar fashion.

---

I _am_ a MacOS user so I can't sympathize with leaving Darwin folks to bite the dust. :)

But it's a good point that regardless of exact mechanism, _some_ kernel virtualization layer will have to be involved. Whether it's qemu or apple containers (running through `Virtualization.Framework`) is a matter of little _fundamental_ consequence (though apple containers could be computationally cheaper - for the cost of building OCI images with ~~full~~ NixOS system).

So I would say the **acceptance criteria** _for MacOS_ would be that one *can* run an interactive test session and see what is going on there, even if it's not as computationally effective as native nspawn on Linux.
