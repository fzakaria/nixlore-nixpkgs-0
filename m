From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: assert user's membership in podman
Date: Tue, 30 Jun 2026 10:07:10 +0000
Message-ID: <536388.rc3497887118@nixpkgs.nixlore.dev>
In-Reply-To: <536388.patch.cc15077c2e04@nixpkgs.nixlore.dev>
References: <536388@nixpkgs.nixlore.dev> <536388.patch.cc15077c2e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536388#discussion_r3497887118
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -618,6 +618,14 @@ in
>                      requires that its running user ${podman.user} has a statically specified uid.
>                    '';
>                  }
> +                {
> +                  assertion =
> +                    cfg.backend == "podman" && podman.user != "root"
> +                    -> lib.elem "podman" config.users.users.${podman.user}.extraGroups;

I think this should consider:
* the users primary group
* should check  `users.groups.podman.members`

I haven't tested this so sorry if any of these suggestions turns out impractical or uneccesary.
