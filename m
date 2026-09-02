From: "yd-null" <yd-null@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pihole-ftl: rotate all configured log files
Date: Wed, 02 Sep 2026 13:41:20 +0000
Message-ID: <558041.rc3914715042@nixpkgs.nixlore.dev>
In-Reply-To: <558041.rc3912615247@nixpkgs.nixlore.dev>
References: <558041@nixpkgs.nixlore.dev> <558041.rc3912615247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558041#discussion_r3914715042
X-GitHub-Login: yd-null
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -503,9 +503,32 @@ in
> [...]
> +      pihole-dnsmasq = {
> +        files = [ "${cfg.logDirectory}/pihole.log" ];
> +        frequency = "daily";
> +        create = "640 ${cfg.user} ${cfg.group}";
> +        rotate = 5;
> +        compress = true;
> +        delaycompress = true;
> +        nomail = true;

Fair point, potentially overriding a global mail policy isn't best practice as a default. I've removed this.
