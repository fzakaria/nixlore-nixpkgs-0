From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 31 Oct 2025 01:46:17 +0000
Message-ID: <437723.rc2479943601@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2479885892@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2479885892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2479943601
X-GitHub-Login: jopejoe1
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

Yes thats indeed breaking, the more i look at it the more i think we should just revert it, and reintroduce it after branch of.
