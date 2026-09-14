From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add `packages` option
Date: Mon, 14 Sep 2026 15:03:54 +0000
Message-ID: <481862.rc4006543339@nixpkgs.nixlore.dev>
In-Reply-To: <481862.patch.8615daad62ea@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev> <481862.patch.8615daad62ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862#discussion_r4006543339
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -162,16 +184,29 @@ in
> [...]
> +      paths = [
> +        cfg.packages
> +        (pkgs.linkFarm "polkitd-conf-dir" {
> +          "share/polkit-1/polkitd.conf" = iniFmt.generate "polkitd.conf" cfg.settings;
> +        })
> +      ];
> +      stripPrefix = "/share/polkit-1";
> +    };

Hmm. Adding the `share/polkit-1/polkitd.conf` in the `symlinkJoin` doesn't sit quite right with me. 

There is also some care required. `polkit.out` exposes `share/polkit-1/polkitd.conf`, we need to ensure the NixOS-provided `polkitd.conf` takes precedence. As it stands, `environment.pathsToLink = [ "/share/polkit-1" ];` creates `/run/current-system/sw/share/polkit-1/polkitd.conf`, which is in conflict with the `etc` version (though the etc version does win).

We have some hacks to make this work:
https://github.com/NixOS/nixpkgs/blob/ef34387ddd751e1ab8857adf4676492d32eb24ec/pkgs/by-name/po/polkit/package.nix#L124-L126
https://github.com/NixOS/nixpkgs/blob/ef34387ddd751e1ab8857adf4676492d32eb24ec/pkgs/by-name/po/polkit/package.nix#L140

I'd *love* to clean this up and stop linking stuff to `/run/current-system/sw/share`, which means we'll want to move to /etc, and figuring out priority is part of that.

Also, related, we may want to use `buildEnv` instead of `symlinkJoin`, because that can actually check (and error) on collisions. That may be a more sensible builder, but then especially we'll have to set `meta.priority` on the nixos config to resolve the collision on `polkitd.conf` (https://nixos.org/manual/nixpkgs/unstable/#sec-buildEnv).

I don't think `buildEnv` supports prefix stripping, but that should be possible to fix.
