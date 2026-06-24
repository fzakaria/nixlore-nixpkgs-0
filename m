From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-talos: init at 26.2.0
Date: Wed, 24 Jun 2026 06:08:08 +0000
Message-ID: <534800.rc3464904435@nixpkgs.nixlore.dev>
In-Reply-To: <534800.patch.87a94eca69e5@nixpkgs.nixlore.dev>
References: <534800@nixpkgs.nixlore.dev> <534800.patch.87a94eca69e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534800#discussion_r3464904435
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-talos/package.nix b/pkgs/by-name/or/ory-talos/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd ${finalAttrs.pname} \
> +      --bash <($out/bin/${finalAttrs.pname} completion bash) \
> +      --fish <($out/bin/${finalAttrs.pname} completion fish) \
> +      --zsh <($out/bin/${finalAttrs.pname} completion zsh)
> +  '';

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd talos \
      --bash <($out/bin/talos completion bash) \
      --fish <($out/bin/talos completion fish) \
      --zsh <($out/bin/talos completion zsh)
  '';
```
generally using pname like this is discouraged because it breaks overriding. better to just hardcode it (don't use mainProgram either)
