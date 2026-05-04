From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: Use Go's native FIPS 140-3 compliance mode instead of BoringCrypto
Date: Mon, 04 May 2026 18:46:19 +0000
Message-ID: <506579.rc3183729704@nixpkgs.nixlore.dev>
In-Reply-To: <506579.rc3152686607@nixpkgs.nixlore.dev>
References: <506579@nixpkgs.nixlore.dev> <506579.rc3152686607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506579#discussion_r3183729704
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
> @@ -44,6 +44,9 @@ lib:
>  
>    # Testing dependencies
>    nixosTests,
> +
> +  # Override options
> +  fips140Mode ? "only",

I'm not very familiar with Go but I went digging, and I think I found the root cause of our problem: https://github.com/golang/go/issues/75166

Added the `tlsmlkem=0` workaround so we don't need `overrideModAttrs`, but that definitely would've been the best solution otherwise so thanks for mentioning it anyway! We should be able to remove it whenever these land in nixpkgs' Go:
https://go-review.googlesource.com/c/go/+/759383
https://go-review.googlesource.com/c/go/+/771961
