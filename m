From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Mon, 27 Apr 2026 12:04:44 +0000
Message-ID: <511890.rc3147126631@nixpkgs.nixlore.dev>
In-Reply-To: <511890.rc3146261802@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev> <511890.rc3146261802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890#discussion_r3147126631
X-GitHub-Login: liberodark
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

Hi,

Yes, because of a problem with the new version.

It's not my preferred method, but without it, there's no build.
Basically, it requires:
`rm package-lock.json & npm install --package-lock-only --ignore-scripts`

Best Regards
