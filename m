From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: assert user's membership in podman
Date: Wed, 08 Jul 2026 08:50:50 +0000
Message-ID: <536388.rc3542538538@nixpkgs.nixlore.dev>
In-Reply-To: <536388.patch.cc15077c2e04@nixpkgs.nixlore.dev>
References: <536388@nixpkgs.nixlore.dev> <536388.patch.cc15077c2e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536388#discussion_r3542538538
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -611,13 +622,27 @@ in
>                  }
>                  {
>                    assertion =
> -                    cfg.backend == "podman" && podman.sdnotify == "healthy" && podman.user != "root"
> -                    -> config.users.users.${podman.user}.uid != null;
> +                    podmanUserIsNotRoot -> podmanUserConfig.createHome && podmanUserConfig.home != "/var/empty";

`podmanUserConfig.createHome` definitly not.

I'm pretty worried about these assertions. If they aren't done right they might screw someone over for a good while, maybe even for multiple release cycles if no fix is backported. And for the other assertions I'm honestly out of my depth to evaluate whether they make sense.
