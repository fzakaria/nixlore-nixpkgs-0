From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnat13: fix patch evaluation
Date: Mon, 01 Jun 2026 10:40:54 +0000
Message-ID: <525243.rc3333477076@nixpkgs.nixlore.dev>
In-Reply-To: <525243.rc3319103635@nixpkgs.nixlore.dev>
References: <525243@nixpkgs.nixlore.dev> <525243.rc3319103635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525243#discussion_r3333477076
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -187,7 +187,9 @@ optionals noSysDirs (
>    .${majorVersion} or [ ]
>  )
>  
> -++ optional (langAda && is13) ./13/gnat13-aarch64-darwin-trampoline.patch
> +++ optional (
> +  langAda && is13 && canApplyIainsDarwinPatches

Also x86_64-darwin will be removed from supported platforms in this release cycle
