From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/akkoma: fix media_proxy base_url assertion and make it more informative
Date: Tue, 30 Jun 2026 16:44:47 +0000
Message-ID: <533739.rc3500418628@nixpkgs.nixlore.dev>
In-Reply-To: <533739.patch.77539dfef5b2@nixpkgs.nixlore.dev>
References: <533739@nixpkgs.nixlore.dev> <533739.patch.77539dfef5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533739#discussion_r3500418628
X-GitHub-Login: illdefined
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

This might be misunderstood as there being a literal main `base_url` configuration setting. And the important aspect is that the host component (domain name) is different.

```suggestion
          `services.akkoma.config.":pleroma".":media_proxy".base_url` must be set to a URL with a different host component (domain name) than the web endpoint when the media proxy is enabled.
```
