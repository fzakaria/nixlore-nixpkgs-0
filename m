From: "GDBlaster" <GDBlaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: Delay clean service so it doesnt slow down boot
Date: Fri, 08 Aug 2025 06:47:37 +0000
Message-ID: <431770.rc2262084387@nixpkgs.nixlore.dev>
In-Reply-To: <431770.rc2261134670@nixpkgs.nixlore.dev>
References: <431770@nixpkgs.nixlore.dev> <431770.rc2261134670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431770#discussion_r2262084387
X-GitHub-Login: GDBlaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -99,6 +99,7 @@ in
>          script = "exec ${lib.getExe cfg.package} clean all ${cfg.clean.extraArgs}";
>          startAt = cfg.clean.dates;
>          path = [ config.nix.package ];
> +        after = [ "default.target" ];

I see your point and I kinda agree but I dont really see a way to make it work

`multi-user.target`, `graphical.target` or `single-user.target` are the ones that respectively make the login screen popup any boot service that is allowed to run before those will do and be waited on

I cant set after all 3 because you use 1 or 2 of them and nh-clean would never be able to run at all
