From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apm-cli: 0.21.0 -> 0.29.0
Date: Wed, 02 Sep 2026 12:57:14 +0000
Message-ID: <558404.rc3914307547@nixpkgs.nixlore.dev>
In-Reply-To: <558404.patch.ee8e2fe01c40@nixpkgs.nixlore.dev>
References: <558404@nixpkgs.nixlore.dev> <558404.patch.ee8e2fe01c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558404#discussion_r3914307547
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apm-cli/package.nix b/pkgs/by-name/ap/apm-cli/package.nix
> @@ -66,12 +79,41 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      "apm_cli"
>    ];
>  
> +  postInstall = ''
> +    install -d "$out/share/apm-cli/scripts"
> +    cp -r scripts/runtime "$out/share/apm-cli/scripts/"
> +    install -Dm755 scripts/github-token-helper.sh "$out/share/apm-cli/scripts/github-token-helper.sh"

You could use `-t` (IIRC) to avoid duplicating the filename.
