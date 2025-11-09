From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pricehist: 1.4.7 -> 1.4.14, adopt
Date: Sun, 09 Nov 2025 09:02:15 +0000
Message-ID: <458066.rc2507742440@nixpkgs.nixlore.dev>
In-Reply-To: <458066.rc2504898790@nixpkgs.nixlore.dev>
References: <458066@nixpkgs.nixlore.dev> <458066.rc2504898790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458066#discussion_r2507742440
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
> @@ -33,10 +33,17 @@ python3Packages.buildPythonApplication rec {
>      pytestCheckHook
>    ];
>  
> +  postPatch = ''
> +    # remove overly restrictive version constraint, all tests complete successfully with latest lxml
> +    substituteInPlace pyproject.toml  --replace-fail \

Changes applied, thank you!
