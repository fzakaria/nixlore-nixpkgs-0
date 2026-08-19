From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: install babashka.cli shell completions on supported versions
Date: Wed, 19 Aug 2026 21:58:23 +0000
Message-ID: <553908.rc3817028088@nixpkgs.nixlore.dev>
In-Reply-To: <553908.patch.a42977ace82a@nixpkgs.nixlore.dev>
References: <553908@nixpkgs.nixlore.dev> <553908.patch.a42977ace82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553908#discussion_r3817028088
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babashka-unwrapped/package.nix b/pkgs/by-name/ba/babashka-unwrapped/package.nix
> @@ -39,11 +40,22 @@ buildGraalvmNativeImage (finalAttrs: {
> [...]
>  
> -  postInstall = ''
> -    installShellCompletion --cmd bb --bash ${./completions/bb.bash}
> -    installShellCompletion --cmd bb --zsh ${./completions/bb.zsh}
> -    installShellCompletion --cmd bb --fish ${./completions/bb.fish}
> -  '';
> +  postInstall =
> +    if lib.versionAtLeast finalAttrs.version "1.13.219" then

If there's only one version in nixpkgs, I think you don't need this `if`. Probably makes more sense to do `if stdenv.hostPlatform.canExecute stdenv.buildPlatform then ... else ...`

Or even something along the lines of
```nix
  postInstall =
    let
      inherit (finalAttrs.meta) mainProgram;
      emulator = stdenv.hostPlatform.emulator buildPackages;
      cmd = "${emulator} $out/bin/${mainProgram} org.babashka.cli/completions snippet --prog ${mainProgram} --shell";
    in
    if (stdenv.hostPlatform.emulatorAvailable buildPackages) then ''
      installShellCompletion --cmd ${mainProgram} \
        --bash <(${cmd} bash) \
        --fish <(${cmd} fish) \
        --zsh <(${cmd} zsh)
    '' else ''
        installShellCompletion --cmd bb --bash ${./completions/bb.bash}
        installShellCompletion --cmd bb --zsh ${./completions/bb.zsh}
        installShellCompletion --cmd bb --fish ${./completions/bb.fish}
    '';
``
