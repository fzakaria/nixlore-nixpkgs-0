From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cl-parse: init at 0.7.0
Date: Sun, 28 Sep 2025 20:05:36 +0000
Message-ID: <446984.rc2386313996@nixpkgs.nixlore.dev>
In-Reply-To: <446984.patch.9c7d895221ca@nixpkgs.nixlore.dev>
References: <446984@nixpkgs.nixlore.dev> <446984.patch.9c7d895221ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446984#discussion_r2386313996
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cl-parse/package.nix b/pkgs/by-name/cl/cl-parse/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd cl-parse \
> +      --bash <($out/bin/cl-parse completion bash) \
> +      --zsh <($out/bin/cl-parse completion zsh) \
> +      --fish <($out/bin/cl-parse completion fish)
> +  '';

This fixes cross build:
```suggestion
  postInstall =
    let
      cl-parse =
        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
          placeholder "out"
        else
          buildPackages.cl-parse;
    in
    ''
      installShellCompletion --cmd cl-parse \
        --bash <(${cl-parse}/bin/cl-parse completion bash) \
        --fish <(${cl-parse}/bin/cl-parse completion fish) \
        --zsh <(${cl-parse}/bin/cl-parse completion zsh)
    '';
```
