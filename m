From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bum: init at 2.3
Date: Thu, 23 Jul 2026 20:57:40 +0000
Message-ID: <504310.rc3641347076@nixpkgs.nixlore.dev>
In-Reply-To: <504310.patch.74f1982916b4@nixpkgs.nixlore.dev>
References: <504310@nixpkgs.nixlore.dev> <504310.patch.74f1982916b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504310#discussion_r3641347076
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bum/package.nix b/pkgs/by-name/bu/bum/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    gitMinimal
> +    zsh
> +  ];

```suggestion
  configureFlags = [
    "re_zsh=1"
    "re_git=1"
  ];
  
  buildInputs = [
    zsh
  ];
  
  nativeBuildInputs = [
    autoreconfHook
    makeWrapper
  ];
  
  postInstall = ''
    for file in $(find $out/bin/ -type f -perm /o+x); do
      wrapProgram $file \
        --prefix PATH : ${lib.makeBinPath [
          gitMinimal
          git-extras
          reuse
          vimPackage
        ]}
    done
  '';

```
The build process doesn't actually *need* zsh or Git, it just wants to make sure they are present, which we can override with `configureFlags`.  Using `zsh` as a `buildInput` allows `patchShebangs` to fix all the shebangs (of the form `#!/usr/bin/env zsh`) during `fixupPhase`.  Wrapping the final executable ensures that all the necessary programs are on `$PATH`.  I added `reuse` and `vimPackage` (an easily overridable version of `vim`) because the build script tries to find them.
