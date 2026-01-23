From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Fri, 23 Jan 2026 22:11:13 +0000
Message-ID: <482512.rc2723027967@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2721689486@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2721689486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2723027967
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,528 @@
> [...]
> +          }
> +      '';
> +
> +    # https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes
> +    boot.kernel.sysctl = mkDefault {
> +      "net.core.rmem_max" = 2500000;
> +      "net.core.wmem_max" = 2500000;
> +    };

Given the custom merging system in the sysctl module, I think dropping mkDefault here makes sense.
