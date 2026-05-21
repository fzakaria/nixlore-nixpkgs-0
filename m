From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.1.0
Date: Thu, 21 May 2026 01:04:00 +0000
Message-ID: <522416.rc3278009523@nixpkgs.nixlore.dev>
In-Reply-To: <522416.patch.4feb94fe96b5@nixpkgs.nixlore.dev>
References: <522416@nixpkgs.nixlore.dev> <522416.patch.4feb94fe96b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522416#discussion_r3278009523
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +        --prefix PATH : ${lib.makeBinPath runtimePrograms}
> +      ''}
> +    )
> +
> +    glibPostInstallHook
> +    gappsWrapperArgsHook
> +    wrapGAppsHook
> +  '';

```suggestion
  preFixup = ''
    gappsWrapperArgs+=(
      --prefix PATH : ${lib.makeBinPath jdks}
      ${lib.optionalString stdenv.hostPlatform.isLinux ''
        --set-default APPIMAGE SJMCL
        --set LD_LIBRARY_PATH ${lib.makeLibraryPath runtimeLibs}
        --prefix PATH : ${lib.makeBinPath runtimePrograms}
      ''}
    )
  '';
```

these hooks should all be ran automatically as long as `glib` and `wrapGAppsHook3` are in the build inputs I believe
