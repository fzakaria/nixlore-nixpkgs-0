From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyfetch: 1.99.0 -> 2.0.1, add versionCheckHook, add updateScript, adopt
Date: Thu, 21 Aug 2025 19:33:05 +0000
Message-ID: <435632.rc2291956935@nixpkgs.nixlore.dev>
In-Reply-To: <435632.patch.35acc490c5f1@nixpkgs.nixlore.dev>
References: <435632@nixpkgs.nixlore.dev> <435632.patch.35acc490c5f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435632#discussion_r2291956935
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
> @@ -48,15 +34,29 @@ python3Packages.buildPythonApplication rec {
>    postInstall = ''
>      mv ./docs/neofetch.1 ./docs/neowofetch.1
>      installManPage ./docs/hyfetch.1 ./docs/neowofetch.1
> +
> +    install -m 755 neofetch $out/bin/neowofetch
>    '';

Sorry, I was looking more at the source and saw this:
```suggestion
    install -m 755 neofetch $out/bin/neowofetch
  ''
  ++ lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd hyfetch \
      --bash <($out/bin/hyfetch --bpaf-complete-style-bash) \
      --fish <($out/bin/hyfetch --bpaf-complete-style-fish) \
      --zsh <($out/bin/hyfetch --bpaf-complete-style-zsh)
  '';
```
