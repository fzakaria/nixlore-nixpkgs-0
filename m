From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sun, 06 Sep 2026 21:15:57 +0000
Message-ID: <543078.rc3945288988@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc3738050025@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc3738050025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3945288988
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

Indeed, I think we can leave native Darwin path off for now. Darwin developers hopefully have access to a nspawn enabled builder and can run their X11 VNC viewer through XQuartz.

> For me that'd be a prerequisite for this to be mergeable, because I don't want to downgrade the debuggability of running tests.

Agreed. **I have the implementation working** (gonna polish it and push here). (With the XQuartz last mile working too - so I can interact with VNC viewer remotely from my Mac.)

> Not sure how the other maintainers see it, but I'd also be open to introduce Wayland

I have ideas on how to make Wayland happen. I will not include it in this PR but I will model the new interface I built such that it can easily get expanded to Wayland later.
