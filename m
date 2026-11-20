From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Fri, 20 Nov 2026 17:41:18 +0000
Message-ID: <573155.rc4645731454@nixpkgs.nixlore.dev>
In-Reply-To: <573155.rc4632944339@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev> <573155.rc4632944339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#discussion_r4645731454
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -400,6 +505,8 @@ in
>    # cond-expand has no chicken-5 clause any more
>    slib-wt-tree = broken;
>    srfi-137 = broken;
> +  # modules are installed with incorrect filenames for some reason, making them unimportable
> +  srfi-227 = broken;

Thanks for noticing! I meant to investigate at least srfi-227 a bit closer because its failure is a bit mysterious. On it now!

The other two are simply broken because the authors ported them to C6 but also tagged that release for C5 without putting the necessary backwards compatibility code  in. Will add comments to that effect.
