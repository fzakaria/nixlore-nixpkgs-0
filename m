From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Thu, 27 Aug 2026 17:35:19 +0000
Message-ID: <556710.rc3874205299@nixpkgs.nixlore.dev>
In-Reply-To: <556710.patch.234f7c97d3e6@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.patch.234f7c97d3e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3874205299
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix b/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix
> @@ -61,7 +61,7 @@ in
>  
>    serviceOpts = {
>      serviceConfig = {
> -      DynamicUser = false;
> +      DynamicUser = true;

Nice that this is now possible! You may want to squash this with "[nixos/prometheus-exporters/fail2ban: use socket group to access socket](https://github.com/NixOS/nixpkgs/pull/556710/changes/6ba3a2db66a3c8008d3f33ce3ef6dd9d08ccd88c)" though, as these permission changes do not need separate commits for the same nixos module. This is a bit confusing. Additionally, [`DynamicUser` is the default](https://github.com/NixOS/nixpkgs/blob/a85fa68917424bb39b04786b21386e854c7983b1/nixos/modules/services/monitoring/prometheus/exporters.nix#L323), so this line may now be omitted entirely.
