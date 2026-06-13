From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: set version in go code
Date: Sat, 13 Jun 2026 19:53:43 +0000
Message-ID: <531428.rc3408524258@nixpkgs.nixlore.dev>
In-Reply-To: <531428.rc3408436855@nixpkgs.nixlore.dev>
References: <531428@nixpkgs.nixlore.dev> <531428.rc3408436855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531428#discussion_r3408524258
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
> @@ -52,6 +52,10 @@ buildGoModule (finalAttrs: {
>  
>    vendorHash = "sha256-6oJgxhGS7aD3I0umTQuVMLzcOhzf53g4TZcCtkKrrc8=";
>  
> +  postPatch = ''
> +    sed -i 's/"dev"/"${finalAttrs.version}"/' internal/version/version.go
> +  '';
> +

I agree with this, there is already precedence in nixpkgs https://github.com/NixOS/nixpkgs/blob/5a8102536e85b60f77a54e5113094cc76d3ff222/pkgs/by-name/bl/blocky/package.nix#L28
