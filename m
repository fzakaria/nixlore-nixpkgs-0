From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 29 Oct 2026 09:52:28 +0000
Message-ID: <524420.rc4410880272@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc3755469230@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc3755469230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4410880272
X-GitHub-Login: Svenum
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

Nop its not that simple:
1. you have to do the things you sad
2. you have to chagne the systemd `after` and `requires` and remove `"docker.service"` to add `"podman.socket"`
3. You have to enable the podman-docker-compatibility `virtualisation.podman.dockerSocket.enable = true;`
4. you have to change the logger: https://pelican.dev/docs/wings/optional-config#running-on-podman
