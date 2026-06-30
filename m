From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: assert user's membership in podman
Date: Tue, 30 Jun 2026 13:56:38 +0000
Message-ID: <536388.rc3499278224@nixpkgs.nixlore.dev>
In-Reply-To: <536388.rc3497887118@nixpkgs.nixlore.dev>
References: <536388@nixpkgs.nixlore.dev> <536388.rc3497887118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536388#discussion_r3499278224
X-GitHub-Login: Borgvall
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

Thanks for pointing this out. Thinking about this, I believe, adding a function `isUserInGroup` would be needed. Unless there is such a function already.
