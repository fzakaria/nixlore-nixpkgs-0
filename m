From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix nix-env eval in cross
Date: Fri, 05 Dec 2025 19:06:59 +0000
Message-ID: <467887.rc2593693248@nixpkgs.nixlore.dev>
In-Reply-To: <467887.patch.d613d20a1303@nixpkgs.nixlore.dev>
References: <467887@nixpkgs.nixlore.dev> <467887.patch.d613d20a1303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467887#discussion_r2593693248
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -10,20 +10,21 @@
>  
>  let
>    # early enough not to rebuild gcc but late enough to have patchelf
> -  earlyPkgs = stdenv.__bootPackages.stdenv.__bootPackages;
> +  earlyPkgs = stdenv.__bootPackages.stdenv.__bootPackages or pkgs;

Cc: @Artturin because you added these originally.  I don't feel great about doing this, but I'm not sure how else to make it eval in general.

This part fails with `--argstr system x86_64-cygwin` because it currently uses the native stdenv.
