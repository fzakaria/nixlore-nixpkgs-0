From: "TheNeikos" <TheNeikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/vm: fix fillDiskWith*
Date: Sat, 25 Apr 2026 17:18:58 +0000
Message-ID: <513033.rc3142300970@nixpkgs.nixlore.dev>
In-Reply-To: <513033.rc3141782757@nixpkgs.nixlore.dev>
References: <513033@nixpkgs.nixlore.dev> <513033.rc3141782757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513033#discussion_r3142300970
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -730,7 +730,8 @@ let
>              memSize
>              ;
>  
> -          debs = (lib.intersperse "|" debs);
> +          debsFlat = lib.flatten debs;
> +          debsGrouped = debs;

Ah! Perfect, thank you. I'll blame lack of typing to make it super hard to follow what gets generated where haha
