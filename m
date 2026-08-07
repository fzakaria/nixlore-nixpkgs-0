From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Fri, 07 Aug 2026 14:41:06 +0000
Message-ID: <550046.rc3736548455@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.24673210d004@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.24673210d004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3736548455
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,316 @@
> [...]
> +      "d ${cfg.stateDir}/files 0755 greenlight greenlight -"
> +    ];
> +
> +    systemd.services."greenlight-seeder" = {
> +      serviceConfig = defaultServiceConfig // {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        ExecStart = pkgs.writeShellScript "greenlight-seeder" ''

script attribute AFAIK shortens that
