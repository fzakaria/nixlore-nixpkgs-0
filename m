From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: set version in go code
Date: Sat, 13 Jun 2026 18:55:56 +0000
Message-ID: <531428.rc3408436855@nixpkgs.nixlore.dev>
In-Reply-To: <531428.patch.82ba60cac5a8@nixpkgs.nixlore.dev>
References: <531428@nixpkgs.nixlore.dev> <531428.patch.82ba60cac5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531428#discussion_r3408436855
X-GitHub-Login: ethancedwards8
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

```suggestion
ldflags = [
  "-X github.com/usememos/memos/internal/version.Version=${finalAttrs.version}"
];
```
good idea, but I think the preferred solution here is to just use ldflags. The example linked also adds the commit, which may be worthwhile too.

https://github.com/usememos/memos/blob/main/.github/workflows/release.yml#L164
