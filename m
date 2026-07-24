From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taws: init at 1.2.1
Date: Fri, 24 Jul 2026 19:58:32 +0000
Message-ID: <538434.rc3647787152@nixpkgs.nixlore.dev>
In-Reply-To: <538434.patch.94143794fa17@nixpkgs.nixlore.dev>
References: <538434@nixpkgs.nixlore.dev> <538434.patch.94143794fa17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538434#discussion_r3647787152
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taws/package.nix b/pkgs/by-name/ta/taws/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd taws \
> +      --bash <($out/bin/taws completion bash) \
> +      --fish <($out/bin/taws completion fish) \
> +      --zsh <($out/bin/taws completion zsh)
> +  '';

```suggestion
  postInstall = 
    let
      exe =
        if (stdenv.buildPlatform.canExecute stdenv.hostPlatform) then
          "$out/bin/taws"
        else
          lib.getExe buildPackages.taws;
    in  
    ''
      installShellCompletion --cmd taws \
        --bash <(${exe} completion bash) \
        --fish <(${exe} completion fish) \
        --zsh  <(${exe} completion zsh)
    '';
```
Here's an alternate pattern that allows the shell completions to be installed when cross-compiling.
