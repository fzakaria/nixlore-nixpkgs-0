From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-cmake: 4.2.0 -> 5.0.0, gz-utils: 3.1.1 -> 4.0.0
Date: Fri, 13 Mar 2026 21:43:39 +0000
Message-ID: <467775.rc2933905068@nixpkgs.nixlore.dev>
In-Reply-To: <467775.patch.37f4d3356794@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev> <467775.patch.37f4d3356794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775#discussion_r2933905068
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -21,41 +22,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
>    doCheck = true;
>  
> -  # Extract the version by matching the tag's prefix.
> -  passthru.updateScript = nix-update-script {
> -    extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];
> -  };
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru = {
    # bulk updater selects wrong tag
    skipBulkUpdates = true;
    updateScript = nix-update-script { 
      extraArgs = [ "--version-regex=gz-cmake(.*)" ]; 
    };
  };
```

The repo is a monorepo (containing multiple packages and a mix of tags being generated), so we need to pass `--version-regex` to disambiguate. We also need to disable bulk updates (they ignore the update script). Otherwise, you get broken updates where the tag gets overwritten improperly.
