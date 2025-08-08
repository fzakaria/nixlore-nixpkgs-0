From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: Delay clean service so it doesnt slow down boot
Date: Fri, 08 Aug 2025 10:20:01 +0000
Message-ID: <431770.rc2262557607@nixpkgs.nixlore.dev>
In-Reply-To: <431770.rc2261134670@nixpkgs.nixlore.dev>
References: <431770@nixpkgs.nixlore.dev> <431770.rc2261134670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431770#discussion_r2262557607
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

Seeing this is a NixOS module, I don't think I follow. If you were upstreaming this as a vendored systemd service to nh, that reasoning would make more sense to me. I also don't know how it would not eval, would it simply not skip firing the service?

Edit: maybe this should be a vendored Systemd service in NH and each individual module system (Nixpkgs, HM, and nix-darwin) could override it as required? Does HM have an equivalent of `systemd.packages`?
