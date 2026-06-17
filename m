From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Wed, 17 Jun 2026 17:21:03 +0000
Message-ID: <524195.rc3430173336@nixpkgs.nixlore.dev>
In-Reply-To: <524195.patch.d8dbd33a5ef0@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev> <524195.patch.d8dbd33a5ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#discussion_r3430173336
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    $out/bin/sbx completion bash > sbx.bash
> +    $out/bin/sbx completion fish > sbx.fish
> +    $out/bin/sbx completion zsh  > sbx.zsh
> +    installShellCompletion sbx.{bash,fish,zsh}
> +
> +    runHook postInstall
> +  '';

macos release has a completely different file structure, with pre-built completions and no install.sh
(formatting might need to be fixed)

```suggestion
  installPhase =
    if stdenv.hostPlatform.isLinux then
  ''
    runHook preInstall

    PREFIX=$out bash ./install.sh

    wrapProgram $out/bin/sbx \
      --prefix PATH : ${lib.makeBinPath [ e2fsprogs ]}

    export HOME=$TMPDIR

    $out/bin/sbx completion bash > sbx.bash
    $out/bin/sbx completion fish > sbx.fish
    $out/bin/sbx completion zsh  > sbx.zsh
    installShellCompletion sbx.{bash,fish,zsh}

    runHook postInstall
  ''
  else
  ''
    runHook preInstall

    mkdir -p $out
    cp -r bin libexec $out/

    installShellCompletion \
      --bash --name sbx.bash completions/bash/sbx \
      --zsh --name _sbx completions/zsh/_sbx \
      --fish --name sbx.fish completions/fish/sbx.fish

    runHook postInstall
  '';
```
