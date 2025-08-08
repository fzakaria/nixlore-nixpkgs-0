From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: Delay clean service so it doesnt slow down boot
Date: Fri, 08 Aug 2025 09:42:03 +0000
Message-ID: <431770.rc2262467296@nixpkgs.nixlore.dev>
In-Reply-To: <431770.rc2261134670@nixpkgs.nixlore.dev>
References: <431770@nixpkgs.nixlore.dev> <431770.rc2261134670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431770#discussion_r2262467296
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -99,6 +99,7 @@ in
>          script = "exec ${lib.getExe cfg.package} clean all ${cfg.clean.extraArgs}";
>          startAt = cfg.clean.dates;
>          path = [ config.nix.package ];
> +        after = [ "default.target" ];

The difference between `default.target` and `multi-user.target` is that the former comes after the graphical session, as far as I can tell. In which case I think this suits the PR's target, as in that you do not want nh clean to delay session login. Though I'm still a little confused about the decision to avoid `multi-user.target`; NixOS does not have nor use a `single-user.target` as far as I'm aware.
