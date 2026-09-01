From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Tue, 01 Sep 2026 20:52:13 +0000
Message-ID: <550046.rc3908333045@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.24673210d004@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.24673210d004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3908333045
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,574 @@
> [...]
> +    };
> +
> +    configureNginx = lib.mkOption {
> +      description = ''
> +        Configure nginx as a reverse proxy for Greenlight.
> +        Alternatively you can configure a reverse-proxy of your choice to serve these paths:
> +
> +        `/ -> ''${pkgs.greenlight}/public`

should this be

`root = "${cfg.package}/share/greenlight/public";`

instead (copied from below)?
