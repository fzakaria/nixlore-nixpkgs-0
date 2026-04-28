From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: Use Go's native FIPS 140-3 compliance mode instead of BoringCrypto
Date: Tue, 28 Apr 2026 08:42:40 +0000
Message-ID: <506579.rc3152686607@nixpkgs.nixlore.dev>
In-Reply-To: <506579.patch.fcb61b04bc4d@nixpkgs.nixlore.dev>
References: <506579@nixpkgs.nixlore.dev> <506579.patch.fcb61b04bc4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506579#discussion_r3152686607
X-GitHub-Login: rorosen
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

This is set it to `on` for getting the vendor hash in the update script, since it fails because of not compliant algorithms otherwise. Wouldn't it be better to set it to `on` here as well? AFAICT the vendored deps pull in not compliant algorithms anyway, so it could be misleading setting `only` here
