From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Mon, 04 May 2026 15:00:11 +0000
Message-ID: <515904.rc3182467502@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3181801726@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3181801726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3182467502
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,306 @@
> [...]
> +
> +    services.tor = lib.mkIf (cfg.client.enable || cfg.router.enable) {
> +      enable = true;
> +
> +      client = {
> +        enable = true;
> +        transparentProxy.enable = true;
> +        dns.enable = true;

No these are needed both in `client` and `router` mode.
