From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 31 Oct 2025 12:41:08 +0000
Message-ID: <437723.rc2481291133@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2479885892@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2479885892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2481291133
X-GitHub-Login: wolfgangwalther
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

> Is there any error message for someone who previously set `config.blacklistedLicenses`? I don’t mind removing it with a throw, but it seems like this will silently start permitting licences a user was specifically trying to opt out of.

Since this possibly has legal consequences for those using this option, this should be dealt with ASAP.
