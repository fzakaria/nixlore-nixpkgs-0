From: "mmenanno" <mmenanno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: 0.1.1 -> 0.2.1
Date: Wed, 07 Oct 2026 22:36:07 +0000
Message-ID: <571486.rc4212732970@nixpkgs.nixlore.dev>
In-Reply-To: <571486.rc4212327614@nixpkgs.nixlore.dev>
References: <571486@nixpkgs.nixlore.dev> <571486.rc4212327614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571486#discussion_r4212732970
X-GitHub-Login: mmenanno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
> @@ -34,6 +34,11 @@ buildGoModule (finalAttrs: {
>  
>    nativeCheckInputs = [ gitMinimal ];
>  
> +  # some tests resolve branches through git and need to run inside a repository
> +  preCheck = ''
> +    git init --quiet

`gitSetupHook` just sets up identity (user name / email) so it doesn't fix the `"not in a Git repository"` issue I was hitting
