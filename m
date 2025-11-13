From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpp: 25.06 -> 25.10, cleanup
Date: Thu, 13 Nov 2025 16:12:11 +0000
Message-ID: <458315.rc2524073934@nixpkgs.nixlore.dev>
In-Reply-To: <458315.rc2524006909@nixpkgs.nixlore.dev>
References: <458315@nixpkgs.nixlore.dev> <458315.rc2524006909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458315#discussion_r2524073934
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -3,130 +3,137 @@
> [...]
> +    ]
> +    ++ lib.optional withRdma rdma-core.dev
> +    ++ lib.optionals withAfXdp [
> +      libelf
> +      libbpf
> +      xdp-tools
> +      zlib.dev
> +    ];

Removing them doesn't cause a rebuild, so I think they are. Fixed.
