From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qogir-icon-theme: 2025-02-15 -> 0-unstable-2025-11-04
Date: Fri, 27 Mar 2026 03:34:37 +0000
Message-ID: <501634.rc2998795396@nixpkgs.nixlore.dev>
In-Reply-To: <501634.rc2997822440@nixpkgs.nixlore.dev>
References: <501634@nixpkgs.nixlore.dev> <501634.rc2997822440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501634#discussion_r2998795396
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qogir-icon-theme/package.nix b/pkgs/by-name/qo/qogir-icon-theme/package.nix
> @@ -45,6 +45,10 @@ lib.checkListOfEnum "${pname}: color variants" [ "standard" "dark" "all" ] color
>      dontPatchELF = true;
>      dontRewriteSymlinks = true;
>  
> +    patches = [
> +      ./2026-03-20-missing-icons.patch
> +    ];

Yes, it would've been easier, but I wanted something that would definitely break if the upstream issue gets fixed. IIRC, patches that can't be applied totally break the derivation, but `ln` error might go unnoticed or be confusing.
