From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 10:34:01 +0000
Message-ID: <589604.rc4627437355@nixpkgs.nixlore.dev>
In-Reply-To: <589604.patch.1d95324e7a5f@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev> <589604.patch.1d95324e7a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#discussion_r4627437355
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -329,10 +329,23 @@ in
>              requires = [ "pelican-setup.service" ];
>              wantedBy = [ "multi-user.target" ];
>  
> +            path = with pkgs; [
> +              php
> +              php.packages.composer
> +              git
> +              unzip

What are `git` and `unzip` used for? They aren't ran in the PluginService file
