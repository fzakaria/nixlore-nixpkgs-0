From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: set version in go code
Date: Sat, 13 Jun 2026 23:55:38 +0000
Message-ID: <531428.rc3408776837@nixpkgs.nixlore.dev>
In-Reply-To: <531428.rc3408436855@nixpkgs.nixlore.dev>
References: <531428@nixpkgs.nixlore.dev> <531428.rc3408436855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531428#discussion_r3408776837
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

> I'm 99% sure this is possible. I'm not at a computer right now but I've done this before

It shouldn't be possible since we do not know the commit sha at evaluation time. There are effectively 3 ways to solve this. 1. IFDs, which are not allowed in nixpkgs. 2. Include from .git at build time. 3. Just include the commit hash in the definition (I have seen this before in nixpkgs). 

In my opinion, while a nice to have, it wouldn't really significant benefits to speak of that would be worth the maintenence/hack.
