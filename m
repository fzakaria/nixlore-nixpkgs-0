From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages: fix evaluation in cross
Date: Sun, 19 Apr 2026 03:42:34 +0000
Message-ID: <511302.rc3106231015@nixpkgs.nixlore.dev>
In-Reply-To: <511302.patch.016041b0e20e@nixpkgs.nixlore.dev>
References: <511302@nixpkgs.nixlore.dev> <511302.patch.016041b0e20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511302#discussion_r3106231015
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -63,7 +66,7 @@ let
>  
>          combinePackages = attrs: callPackage (import ./combine-packages.nix attrs) { };
>  
> -        patchNupkgs = callPackage ./patch-nupkgs.nix { };
> +        patchNupkgs = buildPackages.callPackage ./patch-nupkgs.nix { };

This is needed to avoid changes to the package derivations in cross.  I don't fully understand why, but it must be something to do with the `newScope` breaking splicing.
