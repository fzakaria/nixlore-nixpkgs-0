From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/akkoma: fix media_proxy base_url assertion and make it more informative
Date: Tue, 30 Jun 2026 17:15:04 +0000
Message-ID: <533739.rc3500596112@nixpkgs.nixlore.dev>
In-Reply-To: <533739.rc3500418628@nixpkgs.nixlore.dev>
References: <533739@nixpkgs.nixlore.dev> <533739.rc3500418628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533739#discussion_r3500596112
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -1167,17 +1167,16 @@ in
> [...]
> -        [
> -          ''
> -            `services.akkoma.config.":pleroma".":media_proxy".base_url` must be set when the media proxy is enabled.
> -          ''
> -        ];
> +          -> cfg.config.":pleroma".":media_proxy".base_url != null;
> +        message = ''
> +          `services.akkoma.config.":pleroma".":media_proxy".base_url` must be set to a URL different from the server's main base_url when the media proxy is enabled.

good point, done
