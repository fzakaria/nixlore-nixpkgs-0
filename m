From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Fri, 09 Jan 2026 10:14:37 +0000
Message-ID: <475201.c3728264723@nixpkgs.nixlore.dev>
In-Reply-To: <475201@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#issuecomment-3728264723
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @peat-psuwit kimai is going to need the following patch (in addition to this PR) in order to build correctly again:
> 
> ```diff
> diff --git i/pkgs/by-name/ki/kimai/package.nix w/pkgs/by-name/ki/kimai/package.nix
> index b7c2fc536a66..13acb35cc98c 100644
> --- i/pkgs/by-name/ki/kimai/package.nix
> +++ w/pkgs/by-name/ki/kimai/package.nix
> @@ -40,6 +40,8 @@ php.buildComposerProject2 (finalAttrs: {
>  
>    vendorHash = "sha256-3/LT5HjCpnO3Sz+NshrSMTujtYka0FMyT56qmiEi2t4=";
>  
> +  composerNoPlugins = false;
> +
>    postInstall = ''
>      # Make available the console utility, as Kimai doesn't list this in
>      # composer.json.
> ```
> 
> (See #478020 for more information on the issue; tl;dr: `vendor/autoload_runtime.php` is missing in build output)

Thank you for heads up. I actually discovered as much, and also I'll have to un-comment a line in `postInstall` as well to fix assets installation.

Will file a PR after this one is merged.
