From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Fri, 23 Jan 2026 19:56:27 +0000
Message-ID: <482512.rc2722634035@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2721689486@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2721689486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2722634035
X-GitHub-Login: TheRealGramdalf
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

I did some testing and if you set 
```nix
boot.kernel.sysctl."net.core.rmem_max" = 21000;
```
That's the value that gets used. Using `mkDefault` (putting `21000` at the same priority) the higher value gets used; it looks like there might be some custom logic implemented according to the PR trail starting in #199504.

What do you think of setting this at default priority (drop `mkDefault`) in both traefik and caddy? If someone sets a lower value it would get silently overwritten, but it would at least take the higher value. Not sure if that's wanted behavior though.
