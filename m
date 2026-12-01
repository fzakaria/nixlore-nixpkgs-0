From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: fix version scripts and enable tests
Date: Tue, 01 Dec 2026 15:28:24 +0000
Message-ID: <596145.rc4756500068@nixpkgs.nixlore.dev>
In-Reply-To: <596145.rc4756482062@nixpkgs.nixlore.dev>
References: <596145@nixpkgs.nixlore.dev> <596145.rc4756482062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596145#discussion_r4756500068
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -23,15 +24,36 @@ buildDotnetModule.override
> [...]
>      };
>  
> +    postPatch = ''
> +      # trick git into thinking there's a repo
> +      # and populate .git with the minimal necessary
> +      # info to make the version scripts happy
> +      mkdir -p .git/refs/heads
> +      mkdir -p .git/objects

your nit is my command
