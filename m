From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Thu, 26 Feb 2026 13:55:11 +0000
Message-ID: <490985.rc2859184213@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2859184213
X-GitHub-Login: SigmaSquadron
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

This boolean expression has been used twice already, so it might be worth it to abstract it in a let...in expression.

Also, given how often we make comparisons between `cfg.<name>` and `opt.<name>.default`, it may be worth it to make a custom function based on those library functions that take in a list of string and return the result of an attribute path.
