From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 12:30:53 +0000
Message-ID: <543303.rc3674212425@nixpkgs.nixlore.dev>
In-Reply-To: <543303.rc3673511963@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.rc3673511963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3674212425
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +
> +      "bpfilter-nft-import" = lib.mkIf (cfg.translations.useNftables != null) {
> +        description = "bpfilter nftables Compatibility Translation Worker";
> +        requires = [ "bpfilter.service" ];
> +        after = [ "bpfilter.service" ];
> +        wantedBy = [ "multi-user.target" ];
> +
> +        serviceConfig = {

i don't think so... we could ask scx maintainers
