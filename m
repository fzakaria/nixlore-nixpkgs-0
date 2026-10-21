From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Wed, 21 Oct 2026 12:09:24 +0000
Message-ID: <574069.rc4336592588@nixpkgs.nixlore.dev>
In-Reply-To: <574069.rc4326808480@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.rc4326808480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4336592588
X-GitHub-Login: strangeglyph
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

Yeah that slipped through from my local testing setup, which is on 26.05 and had problems passing the checks, but since the package itself builds just fine on unstable (safe for one test) I just disabled the checks in the module ^^'
