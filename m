From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpupad: 3.4.1 -> 4.7.0
Date: Wed, 21 Oct 2026 06:57:57 +0000
Message-ID: <555353.rc4333899760@nixpkgs.nixlore.dev>
In-Reply-To: <555353.patch.59b60f35bf37@nixpkgs.nixlore.dev>
References: <555353@nixpkgs.nixlore.dev> <555353.patch.59b60f35bf37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555353#discussion_r4333899760
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpupad/package.nix b/pkgs/by-name/gp/gpupad/package.nix
> @@ -3,49 +3,114 @@
> [...]
> +    ":"
> +    (lib.makeLibraryPath [ pipewire ])
> +  ];
> +
> +  # `gpupad` and a symlink to `gpupad` called `gpupad-headless` is installed into `$out/bin`
> +  # The program knows it's in headless mode if the argv0 is gpupad-headless
> +  # Sadly, the implementation of `wrapQtAppsHook` doesn't use --inherit-argv0 when replacing symlinks
> +  # As the automatic wrapping breaks the argv0 logic, so we'll manually wrap the main `gpupad` binary only

```suggestion
  # This means the automatic wrapping breaks the argv0 logic, so we need to manually wrap the main `gpupad` binary only
```

My original comment had a bit of a grammatical error, so I rewrote it.
