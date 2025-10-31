From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 31 Oct 2025 02:52:09 +0000
Message-ID: <437723.rc2480011282@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2479885892@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2479885892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2480011282
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -64,8 +64,8 @@ let
>      in
>      if envVar != "" then envVar != "0" else config.allowNonSource or true;
>  
> -  allowlist = config.allowlistedLicenses or config.whitelistedLicenses or [ ];
> -  blocklist = config.blocklistedLicenses or config.blacklistedLicenses or [ ];
> +  allowlist = config.allowlistedLicenses;
> +  blocklist = config.blocklistedLicenses;

In hindsight, I should have used `mkRenamedOption`. I did not do so because they are undocumented attributes.
