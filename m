From: "Lunitur" <Lunitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Wed, 29 Jul 2026 14:44:36 +0000
Message-ID: <544393.rc3675357643@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3636738994@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3636738994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3675357643
X-GitHub-Login: Lunitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +
> +    users.users.${cfg.user}.linger = true;
> +
> +    systemd.services.moonshine = {
> +      description = "Moonshine game streaming server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      path = cfg.extraPackages;

I tested Heroic and Steam. It worked before because I added xwayland to moonshine deps, now it doesn't because your package removed it. I will re-add xwayland to deps, it fixes this issue. Currently my games work fine.
