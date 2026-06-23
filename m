From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 23 Jun 2026 15:50:48 +0000
Message-ID: <531798.rc3461069721@nixpkgs.nixlore.dev>
In-Reply-To: <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3461069721
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,85 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.initialization =
> +    runCommand "vscode-langservers-extracted-initialization"
> +      {
> +        nativeBuildInputs = [ vscode-langservers-extracted ];

It'd be nice to get the _"definitely-actually the final package"_ via `finalAttrs.finalPackage` here, instead of _"the nixpkgs attr we assume is the final package"_.

The main advantage is that if an end-user overrides this package, the overridden package's tests will still relate to the overridden package.

It also avoids a bit of recursion in the top-level package set.
```suggestion
        nativeBuildInputs = [ finalAttrs.finalPackage ];
```
(and `mkDerivation (finalAttrs: {` on L13, of course)
