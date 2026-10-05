From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNavidromeGoPlugin: fix: pass args properly
Date: Mon, 05 Oct 2026 21:14:24 +0000
Message-ID: <569965.rc4188879397@nixpkgs.nixlore.dev>
In-Reply-To: <569965.patch.be2714e012d7@nixpkgs.nixlore.dev>
References: <569965@nixpkgs.nixlore.dev> <569965.patch.be2714e012d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569965#discussion_r4188879397
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
> @@ -22,17 +22,20 @@ lib.extendMkDerivation {
> [...]
> +      nativeBuildInputs ? [ ],
> +      ldflags ? [ ],
>        passthru ? { },
>        ...
>      }@args:
> -    {
> +    args
> +    // {

Do not do this. This is done for you already.
