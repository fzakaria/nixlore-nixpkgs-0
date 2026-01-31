From: "dir" <dir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vesktop
Date: Sat, 31 Jan 2026 02:00:30 +0000
Message-ID: <484618.c3827163603@nixpkgs.nixlore.dev>
In-Reply-To: <484618@nixpkgs.nixlore.dev>
References: <484618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484618#issuecomment-3827163603
X-GitHub-Login: dir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get the issue fixed on my local nix flake. Basically, the electron builder was trying to code sign the app, which contradicts with what I saw in the package [source](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ve/vesktop/package.nix#L85-L89).

So, I wrote a simple overlay to explicitly disable the macOS code signing via an argument to the electron-builder as opposed to the environment variable. I'm unsure whether the issue with the build process attempting to code sign is due to poor handling of the `CSC_IDENTITY_AUTO_DISCOVERY` env var in the Vesktop nix package, the electron-builder, or something else. But, explicitly passing the `-c.mac.identity=null` to disable the electron-builder code signing does work.

Here is the overlay:
```nix
nixpkgs.overlays = [
    (final: prev: {
      vesktop = prev.vesktop.overrideAttrs (old: {
        buildPhase = ''
          runHook preBuild

          pnpm build
          pnpm exec electron-builder \
            --dir \
            -c.asarUnpack="**/*.node" \
            -c.electronDist=${if prev.stdenv.hostPlatform.isDarwin then "." else "electron-dist"} \
            -c.electronVersion=${prev.electron.version} \
            ${prev.lib.optionalString prev.stdenv.hostPlatform.isDarwin "-c.mac.identity=null"}

          runHook postBuild
        '';
      });
    })
  ];
```

Should be compatible with both Linux & Darwin. Only change is the conditional addition of the `-c.mac.identity=null` electron-builder option.

**EDIT:** Made a slight revision to the overlay to use best practices on the conditional argument.
Before: `${if prev.stdenv.hostPlatform.isDarwin then "-c.mac.identity=null" else ""}`
After: `${prev.lib.optionalString prev.stdenv.hostPlatform.isDarwin "-c.mac.identity=null"}`
