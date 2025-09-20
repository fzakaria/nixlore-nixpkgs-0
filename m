From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: fix building without OpenCL and hardware rendering support
Date: Sat, 20 Sep 2025 22:39:26 +0000
Message-ID: <444749.rc2365857841@nixpkgs.nixlore.dev>
In-Reply-To: <444749.rc2365840552@nixpkgs.nixlore.dev>
References: <444749@nixpkgs.nixlore.dev> <444749.rc2365840552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444749#discussion_r2365857841
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -176,7 +186,11 @@ stdenv.mkDerivation {
> [...]
>      #   binaries, so it skips building & installing any new CLC files.
>      "cross_tools"
> -  ];
> +  ]
> +  # the Dozen drivers depend on libspirv2dxil, but link it statically, and
> +  # libspirv2dxil itself is pretty chonky, so relocate it to its own output in
> +  # case anything wants to use it at some point
> +  ++ lib.optional withDozen "spirv2dxil";

Ah, I see. I’ll defer to K900 on whether to do this or not, then.
