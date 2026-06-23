From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.ghostel: fix build on darwin
Date: Tue, 23 Jun 2026 03:30:46 +0000
Message-ID: <534207.rc3456825694@nixpkgs.nixlore.dev>
In-Reply-To: <534207.rc3452736938@nixpkgs.nixlore.dev>
References: <534207@nixpkgs.nixlore.dev> <534207.rc3452736938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534207#discussion_r3456825694
X-GitHub-Login: jian-lin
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

> The linux should be failed without this patch. For current successes, I think it is a bug in nix/sandbox failing to check this escape.

Interesting.  Without this patch, I can see these lines in the log of `ghostel.module` on linux but the build still succeeds.

> install -C .zig-cache/o/<some-hash>/ghostel-module.version /nix/store/ghostel-module.version
> install -C .zig-cache/o/<some-hash>/libghostel-module.version /nix/store/ghostel-module.so
