From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: Use Go's native FIPS 140-3 compliance mode instead of BoringCrypto
Date: Sun, 03 May 2026 21:51:41 +0000
Message-ID: <506579.rc3178823732@nixpkgs.nixlore.dev>
In-Reply-To: <506579.rc3152686607@nixpkgs.nixlore.dev>
References: <506579@nixpkgs.nixlore.dev> <506579.rc3152686607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506579#discussion_r3178823732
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

Hm this also means I cannot just run `nix-build -A rke_1_33` on https://github.com/NixOS/nixpkgs/pull/506616 without having built `goModules` already, otherwise it fails while vendoring.

What do you think of using `overrideModAttrs` to always set `fips140=on` for vendoring?
