From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nemorosa: init service
Date: Sun, 04 Jan 2026 22:36:25 +0000
Message-ID: <462968.rc2659976893@nixpkgs.nixlore.dev>
In-Reply-To: <462968.patch.f00abc949432@nixpkgs.nixlore.dev>
References: <462968@nixpkgs.nixlore.dev> <462968.patch.f00abc949432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462968#discussion_r2659976893
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/nemorosa.nix b/nixos/modules/services/torrent/nemorosa.nix
> @@ -0,0 +1,228 @@
> [...]
> +
> +    group = mkOption {
> +      type = str;
> +      default = "nemorosa";
> +      description = "Group to run nemorosa as.";
> +    };
> +
> +    configDir = mkOption {

Meh. My understanding is that the current state of the art for modules is to bind mount directories (in the user's configuration) rather than let their path be configurable (in the module).

I'd remove this and logic related to it (`tmpfiles`).
