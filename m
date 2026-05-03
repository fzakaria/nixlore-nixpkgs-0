From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: Use Go's native FIPS 140-3 compliance mode instead of BoringCrypto
Date: Sun, 03 May 2026 08:13:54 +0000
Message-ID: <506579.rc3177829494@nixpkgs.nixlore.dev>
In-Reply-To: <506579.rc3152686607@nixpkgs.nixlore.dev>
References: <506579@nixpkgs.nixlore.dev> <506579.rc3152686607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506579#discussion_r3177829494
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

I figured that since RKE2 advertises FIPS140 compliance and `only` seems to work fine it'd make sense to use it, though I don't really have a preference either way. If you think it'd be better to set it to `on` I can update the PR, up to you
