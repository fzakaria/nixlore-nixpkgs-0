From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add per-tunnel protocol option
Date: Sat, 13 Jun 2026 07:37:39 +0000
Message-ID: <519319.rc3407612492@nixpkgs.nixlore.dev>
In-Reply-To: <519319.patch.d836577704ed@nixpkgs.nixlore.dev>
References: <519319@nixpkgs.nixlore.dev> <519319.patch.d836577704ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519319#discussion_r3407612492
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -240,6 +240,23 @@ in
> [...]
> +                  "http2"
> +                  "quic"
> +                ];
> +                default = "auto";
> +                description = ''
> +                  Specifies the protocol used to establish a connection between `cloudflared` and the Cloudflare global network.
> +
> +                  The value `auto` lets `cloudflared` choose the protocol (currently QUIC, falling back to HTTP/2). Set to `http2` to work around QUIC/UDP connectivity issues, such as restrictive firewalls, broken UDP path MTU, or QUIC interop bugs (see e.g. [zhaofengli/attic#281](https://github.com/zhaofengli/attic/issues/281)). Set to `quic` to force QUIC.

I think we should remove the link to an issue in the attic repo. Otherwise LGTM.
