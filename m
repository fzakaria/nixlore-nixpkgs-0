From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscreen: init at 1.1.0
Date: Sun, 25 Jan 2026 15:26:03 +0000
Message-ID: <483633.rc2725624061@nixpkgs.nixlore.dev>
In-Reply-To: <483633.patch.5b2d48f1a1c9@nixpkgs.nixlore.dev>
References: <483633@nixpkgs.nixlore.dev> <483633.patch.5b2d48f1a1c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483633#discussion_r2725624061
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    ''}
> +
> +    ${lib.optionalString stdenv.hostPlatform.isLinux ''
> +      npm exec electron-builder -- \
> +        --dir \
> +        -c.electronDist=${electron.dist} \
> +        -c.electronVersion=${electron.version}
> +    ''}

We can deduplicate this a bit by manually symlinking `electron-dist` on Linux - arguably the Electron setup part should be done in `configurePhase` instead, but that doesn't matter nearly as much


```suggestion
    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
      # electronDist needs to be modifiable on Darwin
      cp -r ${electron.dist} electron-dist
      chmod -R u+w electron-dist

      # Disable code signing during build on macOS.
      # https://github.com/electron-userland/electron-builder/blob/fa6fc16/docs/code-signing.md#how-to-disable-code-signing-during-the-build-process-on-macos
      export CSC_IDENTITY_AUTO_DISCOVERY=false
    ''}
    ${lib.optionalString stdenv.hostPlatform.isLinux ''
      ln ${electron.dist} electron-dist
    ''}
    
    npm exec electron-builder -- \
      --dir \
      -c.electronDist=electron-dist \
      -c.electronVersion=${electron.version}
```
