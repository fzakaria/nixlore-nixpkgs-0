From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sun, 18 Oct 2026 11:30:33 +0000
Message-ID: <547296.rc4306846439@nixpkgs.nixlore.dev>
In-Reply-To: <547296.patch.6c4747ca195d@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.patch.6c4747ca195d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4306846439
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libloot/default.nix b/pkgs/development/python-modules/libloot/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    git
> +  ]
> +  ++ (with rustPlatform; [
> +    cargoSetupHook
> +    maturinBuildHook
> +  ]);

Having `git` present does not make `LIBLOOT_REVISION` get set to a correct value, even though `build.rs` is no longer complaining. It just gets set to an empty string.
(we need the `.git` directory to still have some of its files for `git rev-parse` to work)

If you remove `git` from the PATH, `libloot_revision()` will return `"unknown"` instead of `""`, which is more correct IMO.

We could also manually set `env.LIBLOOT_REVISION` to something, but I personally like `"unknown"` better

```suggestion
  nativeBuildInputs = with rustPlatform; [
    cargoSetupHook
    maturinBuildHook
  ];
```

(checked via: `import loot; print(loot.libloot_revision())`)

(also, don't forget to remove `git` from the top of the file)
