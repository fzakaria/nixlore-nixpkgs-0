From: "20Finger-Squared" <20Finger-Squared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Fri, 13 Feb 2026 16:14:37 +0000
Message-ID: <470575.rc2804985537@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2804134041@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2804134041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2804985537
X-GitHub-Login: 20Finger-Squared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/dwm/module.nix b/nixos/modules/services/x11/window-managers/dwm/module.nix
> @@ -0,0 +1,612 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    services.xserver = {
> +      enable = true;
> +      windowManager.dwm = {
> +        enable = true;
> +        package = cfg.finalPackage;
> +      };

While initially you'd think having the duplicated option maybe be odd it's for a main reason: if people want to pull the binary not the source code as the config modifies the src thus having to compile. Also I am merging these two files together inside `dwm/`.
