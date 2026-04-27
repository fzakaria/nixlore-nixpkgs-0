From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Mon, 27 Apr 2026 16:17:30 +0000
Message-ID: <511890.rc3148717582@nixpkgs.nixlore.dev>
In-Reply-To: <511890.rc3146261802@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev> <511890.rc3146261802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890#discussion_r3148717582
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -146,14 +151,19 @@ buildNpmPackage {
> [...]
>      '';
>    };
>  
> -  npmDepsHash = "sha256-d/2JKGdC/tgDOo4Qr/0g83lh5gW6Varr0vkZUZe+WTA=";
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +  '';
> +

Is this something that can be addressed upstream? If so, I'd rather have them fix it there, and we'll wait for the next version.
