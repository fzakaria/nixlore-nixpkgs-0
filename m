From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talm: init at 0.22.1
Date: Thu, 19 Feb 2026 21:27:17 +0000
Message-ID: <488273.rc2830250341@nixpkgs.nixlore.dev>
In-Reply-To: <488273.patch.48514a537358@nixpkgs.nixlore.dev>
References: <488273@nixpkgs.nixlore.dev> <488273.patch.48514a537358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488273#discussion_r2830250341
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talm/package.nix b/pkgs/by-name/ta/talm/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  checkFlags = [ "-skip=^TestRenderWithDNS$" ];
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd talm \
> +      --bash <($out/bin/talm completion bash) \
> +      --fish <($out/bin/talm completion fish) \
> +      --zsh <($out/bin/talm completion zsh)
> +  '';

```suggestion
  '';
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```
