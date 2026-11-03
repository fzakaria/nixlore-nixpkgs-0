From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Tue, 03 Nov 2026 21:37:28 +0000
Message-ID: <547296.rc4460734296@nixpkgs.nixlore.dev>
In-Reply-To: <547296.patch.3c4b79821c54@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.patch.3c4b79821c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4460734296
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  postFixup = ''
> +    makeWrapperArgs+=(
> +        --prefix PYTHONPATH : "$program_PYTHONPATH"
> +        --suffix PATH : "${lib.escapeShellArg (lib.makeBinPath finalAttrs.runtimeInputs)}"

Sorry, slight miscommunication on my part. `escapeShellArg` is instead of wrapping with quotes (it's a more robust alternative). You shouldn't have your own quotes around an escaped arg.


```suggestion
        --suffix PATH : ${lib.escapeShellArg (lib.makeBinPath finalAttrs.runtimeInputs)}
```

(The reason to use something like `escapeShellArg`, instead of manual quote-wrapping, is because it is theoretically possible for something added to `runtimeInputs` to have a quote or other shell syntax in its path-string)
