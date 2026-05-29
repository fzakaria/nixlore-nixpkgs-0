From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnat13: fix patch evaluation
Date: Fri, 29 May 2026 09:09:50 +0000
Message-ID: <525243.rc3323329391@nixpkgs.nixlore.dev>
In-Reply-To: <525243.rc3319103635@nixpkgs.nixlore.dev>
References: <525243@nixpkgs.nixlore.dev> <525243.rc3319103635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525243#discussion_r3323329391
X-GitHub-Login: sempiternal-aurora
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

Ah, another thing I realised, x86_64-darwin is already failing, because we moved the gnat-darwin-dylib-install-name patch below the iains patches, and then installed them unconditionally, as the gnat14 patch applies to gnat13 after the iains patches, but as we only apply the iains patches on aarch64-darwin, this means the dylib install name patch doesn't apply on gnat13 for x86_64-darwin. Will need to keep that in mind for backporting @zinzilulo
