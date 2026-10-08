From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgdb: update download URL
Date: Thu, 08 Oct 2026 19:47:13 +0000
Message-ID: <570729.rc4223440869@nixpkgs.nixlore.dev>
In-Reply-To: <570729.patch.f27becf6c71e@nixpkgs.nixlore.dev>
References: <570729@nixpkgs.nixlore.dev> <570729.patch.f27becf6c71e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570729#discussion_r4223440869
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgdb/package.nix b/pkgs/by-name/cg/cgdb/package.nix
> @@ -12,25 +13,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "--warnings=no-portability"
> +  ];
> +
> +  # VERSION file must exist with the cgdb version
> +  preAutoreconf = ''
> +    export AUTOMAKE_FLAGS="--foreign --add-missing --copy"
> +    echo ${finalAttrs.version} > VERSION
> +  '';

postPatch is where we commonly create these (version stamp) files.
