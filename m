From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgrc: init at 0.6.5
Date: Thu, 08 Jan 2026 05:57:18 +0000
Message-ID: <475839.rc2670973906@nixpkgs.nixlore.dev>
In-Reply-To: <475839.patch.a458376fcc5d@nixpkgs.nixlore.dev>
References: <475839@nixpkgs.nixlore.dev> <475839.patch.a458376fcc5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475839#discussion_r2670973906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rg/rgrc/package.nix b/pkgs/by-name/rg/rgrc/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    installManPage doc/rgrc.1
> +    installShellCompletion --cmd rgrc \
> +      --bash <($out/bin/rgrc --completions bash) \
> +      --fish <($out/bin/rgrc --completions fish) \
> +      --zsh <($out/bin/rgrc --completions zsh)
> +
> +    install -Dm644 share/conf.* -t $out/share/rgrc/
> +  '';

```suggestion
  postInstall = ''
    installManPage doc/rgrc.1
    install -Dm644 share/conf.* -t $out/share/rgrc/
  ''
  + lib.optionalString stdenv.buildPlatform.canExecute stdenv.hostPlatform ''
    installShellCompletion --cmd rgrc \
      --bash <($out/bin/rgrc --completions bash) \
      --fish <($out/bin/rgrc --completions fish) \
      --zsh <($out/bin/rgrc --completions zsh)
  '';
```
