From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: Delay clean service so it doesnt slow down boot
Date: Thu, 07 Aug 2025 18:34:58 +0000
Message-ID: <431770.rc2261134670@nixpkgs.nixlore.dev>
In-Reply-To: <431770.patch.bfa19339391c@nixpkgs.nixlore.dev>
References: <431770@nixpkgs.nixlore.dev> <431770.patch.bfa19339391c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431770#discussion_r2261134670
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -99,6 +99,7 @@ in
>          script = "exec ${lib.getExe cfg.package} clean all ${cfg.clean.extraArgs}";
>          startAt = cfg.clean.dates;
>          path = [ config.nix.package ];
> +        after = [ "default.target" ];

Would it not be better to directly specify `multi-user.target` here instead? `default.target` can point to a different target which could change the behaviour of this service. For example, booting the system with the `systemd.unit=` flag might erroneously cause this service to run when it might not be intended.
