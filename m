From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gophish: disable brittle attachment test
Date: Wed, 18 Nov 2026 20:05:47 +0000
Message-ID: <589911.rc4620054121@nixpkgs.nixlore.dev>
In-Reply-To: <589911.rc4619054067@nixpkgs.nixlore.dev>
References: <589911@nixpkgs.nixlore.dev> <589911.rc4619054067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589911#discussion_r4620054121
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophish/package.nix b/pkgs/by-name/go/gophish/package.nix
> @@ -15,6 +15,12 @@ buildGoModule (finalAttrs: {
>      hash = "sha256-6OUhRB2d8k7h9tI3IPKy9f1KoEx1mvGbxQZF1sCngqs=";
>    };
>  
> +  # Go 1.27 changed DEFLATE output, breaking the byte-for-byte ZIP comparison.
> +  # https://go.dev/doc/go1.27#compressflatepkgcompressflate
> +  postPatch = ''

Of course... That makes more sense. Thanks for the review.
