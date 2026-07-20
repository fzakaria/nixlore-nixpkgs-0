From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 26.0.1 -> 26.0.2; _7zz-rar: move to pkgs/by-name
Date: Mon, 20 Jul 2026 18:46:34 +0000
Message-ID: <543354.rc3616734634@nixpkgs.nixlore.dev>
In-Reply-To: <543354.patch.345d2059b5b4@nixpkgs.nixlore.dev>
References: <543354@nixpkgs.nixlore.dev> <543354.patch.345d2059b5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543354#discussion_r3616734634
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
> @@ -138,7 +140,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        attrPath = "_7zz";
> +        extraArgs = [ "--use-github-releases" ];
> +      })
> +      (nix-update-script {
> +        attrPath = "_7zz-rar";
> +        extraArgs = [ "--version=skip" ];
> +      })
> +    ];

Wouldn't just setting the attrpath stop the -rar variant from running?
