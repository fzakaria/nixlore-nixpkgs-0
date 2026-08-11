From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Tue, 11 Aug 2026 15:45:26 +0000
Message-ID: <544393.rc3759471311@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3636738994@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3636738994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3759471311
X-GitHub-Login: neobrain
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

Makes sense, works fine in the latest version. Thanks!
