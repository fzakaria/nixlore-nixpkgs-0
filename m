From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgConfigCheckHook: fix pkg-config propagation
Date: Mon, 09 Nov 2026 06:20:41 +0000
Message-ID: <585253.rc4509964907@nixpkgs.nixlore.dev>
In-Reply-To: <585253.patch.dfb741196273@nixpkgs.nixlore.dev>
References: <585253@nixpkgs.nixlore.dev> <585253.patch.dfb741196273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585253#discussion_r4509964907
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
> @@ -9,7 +9,10 @@
>  makeSetupHook {
>    name = "pkg-config-check-hook";
>  
> -  propagatedNativeBuildInputs = [ buildPackages.pkg-config ];
> +  # setupHooks go in nativeBuildInputs (or nativeInstallCheckInputs), so their
> +  # propagatedBuildInputs go into the consumers' nativeBuildInputs
> +  # see makeSetupHook docs
> +  propagatedBuildInputs = [ buildPackages.pkg-config ];

Unsure why this is here, but now that it is in `[propagated]buildInputs` it needs to be a `host->target` dep, not a `build->host` dep. 
```suggestion
  propagatedBuildInputs = [ pkg-config ];
```
