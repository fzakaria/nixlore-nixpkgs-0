From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:27:26 +0000
Message-ID: <574069.rc4326808480@nixpkgs.nixlore.dev>
In-Reply-To: <574069.patch.537ca37b29cd@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.patch.537ca37b29cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4326808480
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fluxer/media-proxy.nix b/nixos/modules/services/networking/fluxer/media-proxy.nix
> @@ -0,0 +1,59 @@
> [...]
> +            (lib.optional cfg.aux.nats.enable "nats.service")
> +            ++ (lib.optional cfg.aux.seaweedfs.enable "seaweedfs.service");
> +
> +          environment = settingsToEnvVars cfg.media-proxy.settings;
> +
> +          script = ''
> +            set -u
> +            ${lib.getExe (pkgs.fluxer-server.media-proxy.overrideAttrs { doCheck = false; })}

Why? Tests seem to pass.
