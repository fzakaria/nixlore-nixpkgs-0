From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: set version in go code
Date: Sat, 13 Jun 2026 20:39:31 +0000
Message-ID: <531428.rc3408578360@nixpkgs.nixlore.dev>
In-Reply-To: <531428.rc3408436855@nixpkgs.nixlore.dev>
References: <531428@nixpkgs.nixlore.dev> <531428.rc3408436855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531428#discussion_r3408578360
X-GitHub-Login: uku3lig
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

Thank you, this worked. `ldflags` was my original approach but I didn't manage to make it work for some reason, but yours works. Also I don't think having the commit matters that much, especially since it would require keeping the .git and somehow extracting the rev and pass it to the ldflags.
