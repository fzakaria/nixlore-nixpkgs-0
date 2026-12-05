From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modular-services: allow running as user-level systemd services
Date: Sat, 05 Dec 2026 21:42:24 +0000
Message-ID: <524517.rc4813487454@nixpkgs.nixlore.dev>
In-Reply-To: <524517.r6206158897@nixpkgs.nixlore.dev>
References: <524517@nixpkgs.nixlore.dev> <524517.r6206158897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524517#discussion_r4813487454
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/user/default.nix b/nixos/modules/system/service/systemd/user/default.nix
> @@ -0,0 +1,208 @@
> [...]
> +    };
> +
> +  # Like system/default.nix's makeUnits, but prefixes with "${userName}--" and
> +  # suppresses WantedBy= on services (auto-start is wired per-user via the profile package).
> +  makeUnits =
> +    userName: unitType: prefix: service:
> +    concatMapAttrs (unitName: unitModule: {
> +      "${userName}--${dash prefix unitName}" =

Doing globally installed users units first might be a better fit.

I didn't spot something that would make the unit only apply to the intended user.
