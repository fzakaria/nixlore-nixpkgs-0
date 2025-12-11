From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob-nvim: init at 4.1.6
Date: Thu, 11 Dec 2025 20:47:52 +0000
Message-ID: <469880.rc2612019125@nixpkgs.nixlore.dev>
In-Reply-To: <469880.patch.24392eba9897@nixpkgs.nixlore.dev>
References: <469880@nixpkgs.nixlore.dev> <469880.patch.24392eba9897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469880#discussion_r2612019125
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bob-nvim/package.nix b/pkgs/by-name/bo/bob-nvim/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd bob \
> +      --bash <($out/bin/bob complete bash) \
> +      --fish <($out/bin/bob complete fish) \
> +      --zsh <($out/bin/bob complete zsh) \
> +      --nushell <($out/bin/bob complete nushell)
> +  '';

```suggestion
  postInstall = let
    bob = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/bob${stdenv.hostPlatform.extensions.executable}";
  in
    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
      installShellCompletion --cmd bob \
        --bash <(${bob} complete bash) \
        --fish <(${bob} complete fish) \
        --zsh <(${bob} complete zsh) \
        --nushell <(${bob} complete nushell)
    '';
```
I've seen this kind of pattern used before (e.g. in [ripgrep](https://github.com/NixOS/nixpkgs/blob/8366a569873219932fd9ee93065859b16f85e554/pkgs/by-name/ri/ripgrep/package.nix#L15-L16)), might be worth adding it here.
