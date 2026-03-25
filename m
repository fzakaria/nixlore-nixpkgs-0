From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 15:13:38 +0000
Message-ID: <461699.rc2988940820@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988940820
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/mkCataclysm.nix b/pkgs/games/cataclysm-dda/mkCataclysm.nix
> @@ -0,0 +1,192 @@
> [...]
> +        (lib.cmakeBool "TILES" finalAttrs.hasTiles)
> +        (lib.cmakeBool "USE_XDG_DIR" useXdgDir)
> +        (lib.cmakeBool "USE_HOME_DIR" (!useXdgDir))
> +      ];
> +
> +      dontStrip = args.dontStrip or isDebug;
> +
> +      postInstall = args.postInstall or lib.optionalString stdenv.hostPlatform.isDarwin ''

Hmm, could this be better? So that if someone overrides `postInstall` on darwin, the existing `postInstall` is kept. I don't know if that's desired though. It's also not documented right now that this is a potential argument, so to me either way seems okay...

```suggestion
      postInstall = (args.postInstall or "") + lib.optionalString stdenv.hostPlatform.isDarwin ''
```
