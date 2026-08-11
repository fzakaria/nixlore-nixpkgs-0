From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Tue, 11 Aug 2026 12:57:28 +0000
Message-ID: <524420.rc3758132352@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc3755469230@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc3755469230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3758132352
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,125 @@
> [...]
> +      type = types.port;
> +      default = 8080;
> +      description = "Port Wings listens on.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    virtualisation.docker.enable = mkDefault true;

Yes, this is completely supported. Just

```
virtualisation = {
  docker.enable = mkForce false;
  podman.enable = true;
  oci-containers.backend = "podman";
};
```
