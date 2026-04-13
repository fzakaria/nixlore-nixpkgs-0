From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Mon, 13 Apr 2026 01:27:45 +0000
Message-ID: <507097.rc3070501177@nixpkgs.nixlore.dev>
In-Reply-To: <507097.rc3070227453@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev> <507097.rc3070227453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#discussion_r3070501177
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/podman.nix b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
> @@ -0,0 +1,164 @@
> [...]
> +      Restart = "on-failure";
> +    };
> +
> +    environment.CONTAINER_HOST = cfg.podmanSocket;
> +
> +    path = [ config.virtualisation.podman.package.helpersBin ];
> +
> +    after = lib.optional config.virtualisation.podman.enable "podman.service";

But especially if it is a noop, it shouldn't be included in the unit file then?
