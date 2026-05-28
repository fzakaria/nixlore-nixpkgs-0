From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnat13: fix patch evaluation
Date: Thu, 28 May 2026 16:03:20 +0000
Message-ID: <525243.rc3319103635@nixpkgs.nixlore.dev>
In-Reply-To: <525243.patch.10eb89c9785f@nixpkgs.nixlore.dev>
References: <525243@nixpkgs.nixlore.dev> <525243.patch.10eb89c9785f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525243#discussion_r3319103635
X-GitHub-Login: zinzilulo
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

```suggestion
  langAda && is13 && targetPlatform.isDarwin
```
