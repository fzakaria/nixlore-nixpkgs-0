From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Wed, 04 Mar 2026 13:50:06 +0000
Message-ID: <490985.rc2883910162@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859184213@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859184213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2883910162
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,540 @@
> [...]
> +    # https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes
> +    boot.kernel.sysctl = {
> +      "net.core.rmem_max" = 2500000;
> +      "net.core.wmem_max" = 2500000;
> +    };
> +
> +    # If a dynamic file or directory has been set, add it as a provider in the static configuration
> +    services.traefik = mkIf (cfg.static.file == opt.static.file.default) {

good idea, done!
