From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: drop, replace with floorp-bin; init at 12.1.4
Date: Fri, 05 Sep 2025 17:36:55 +0000
Message-ID: <439994.rc2325683434@nixpkgs.nixlore.dev>
In-Reply-To: <439994.patch.02794ad4d56a@nixpkgs.nixlore.dev>
References: <439994@nixpkgs.nixlore.dev> <439994.patch.02794ad4d56a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439994#discussion_r2325683434
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +  ''
> +  + (
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        mkdir -p $out/Applications
> +        mv Firefox*.app "$out/Applications/Floorp.app"

```suggestion
        mv Floorp.app "$out/Applications/Floorp.app"
```

Fix for
```
building '/nix/store/p5bznpimv1hwiqkl3pk0v3jizglw3zry-floorp-bin-unwrapped-12.1.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/9v2f51iy2kafh0ihbdxm4m2rgv874ay2-floorp-macOS-universal.dmg
source root is .
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
mv: missing destination file operand after '/nix/store/1d7q14gbwjwsrzdba98l5ad1flinc39a-floorp-bin-unwrapped-12.1.4/Applications/Floorp.app'
Try 'mv --help' for more information.
```

The built package doesn't start though
