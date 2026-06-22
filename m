From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.ghostel: fix build on darwin
Date: Mon, 22 Jun 2026 13:52:58 +0000
Message-ID: <534207.rc3452736938@nixpkgs.nixlore.dev>
In-Reply-To: <534207.patch.a820ef46e60e@nixpkgs.nixlore.dev>
References: <534207@nixpkgs.nixlore.dev> <534207.patch.a820ef46e60e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534207#discussion_r3452736938
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -47,6 +48,15 @@ let
>  
>      zigBuildFlags = finalAttrs.zigCheckFlags;
>  
> +    # upstream issue: https://github.com/dakra/ghostel/issues/446
> +    postPatch = ''
> +      substituteInPlace build.zig \
> +        --replace-fail '.macos => "../ghostel-module.dylib",' \
> +                       '.macos => "ghostel-module.dylib",' \

I suggest to remove this conversion, or whole `moduleOutputName` in `build.zig`. 
Because the installation is taken from `b.addLibrary`. Such A module is for local installation (related to source), IMO.
With such a patch, there should be two dylib. One is `${ghostel.passthru.module}/ghostel-module.dylib` from this patch and the other is `${ghostel.passthru.module}/lib/ghostel-module.dylib` as expect.

The linux should be failed without this patch. For current successes, I think it is a bug in nix/sandbox  failing to check this escape.
