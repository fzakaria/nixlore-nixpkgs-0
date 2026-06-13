From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: set version in go code
Date: Sat, 13 Jun 2026 23:06:41 +0000
Message-ID: <531428.rc3408733307@nixpkgs.nixlore.dev>
In-Reply-To: <531428.rc3408436855@nixpkgs.nixlore.dev>
References: <531428@nixpkgs.nixlore.dev> <531428.rc3408436855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531428#discussion_r3408733307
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

> You can use finalAttrs.src.rev

You... can't, actually. In the case of this derivation rev is the tag name, and if tag were to be used instead, rev would just evaluate to `refs/tags/<version>`. You're probably thinking of flakes' `rev` and `shortRev` attributes, which do contain commit hashes.

As far as I know if you want to get a commit hash, you have to set `keepDotGit = true` (because github source archives don't keep it), and using something like `git rev-parse HEAD` to get the sha1.
