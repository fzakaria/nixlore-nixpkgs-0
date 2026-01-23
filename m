From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Fri, 23 Jan 2026 05:01:16 +0000
Message-ID: <470575.rc2719613409@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2715615929@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2715615929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2719613409
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,628 @@
> [...]
> +    services = {
> +      libinput.enable = true;
> +      xserver = {
> +        enable = true;
> +        windowManager.dwm = {
> +          enable = true;
> +          package = dwm;
> +        };

Means instead of having a `programs.dwm` and `windowManager.dwm`, we should implement the features of this PR into the existing `windowManager.dwm` module to avoid duplication, confusion, fragmentation, and other potential issues.
