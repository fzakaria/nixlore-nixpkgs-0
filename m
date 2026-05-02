From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Sat, 02 May 2026 15:44:12 +0000
Message-ID: <506700.rc3176847509@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3142210299@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3142210299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3176847509
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -41,448 +35,490 @@ lib.fix (
> [...]
> +            outputs = [ outName ];
> 
> -      # remove fake derivations (without 'outPath') to avoid undesired build dependencies
> -      paths = builtins.catAttrs "outPath" pkgList.nonbin;
> +            # force the output to be ${outName} or nix-env will not work
> +            preHook = ''
> +              export out="''${outputs[0]}"
> +            '';

And I can't believe I pushed this without checking. My bash variables were all wrong. The last update actually builds, tests are successful (so far, my computer is slow!).
