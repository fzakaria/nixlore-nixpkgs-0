From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.1.0
Date: Sat, 23 May 2026 13:14:26 +0000
Message-ID: <522416.rc3292828683@nixpkgs.nixlore.dev>
In-Reply-To: <522416.patch.4feb94fe96b5@nixpkgs.nixlore.dev>
References: <522416@nixpkgs.nixlore.dev> <522416.patch.4feb94fe96b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522416#discussion_r3292828683
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    )
> +
> +    glibPostInstallHook
> +    gappsWrapperArgsHook
> +    wrapGAppsHook
> +  '';
> +
> +  inherit (sjmcl-unwrapped) meta;

```suggestion
  meta = {
    inherit (sjmcl-unwrapped.meta)
      description
      homepage
      changelog
      license
      maintainers
      mainProgram
      platforms
      ;
  };
```

We can't do this as this will cause issues with `meta.position`.
