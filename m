From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokstat: init at 0.5.0
Date: Mon, 16 Feb 2026 23:14:38 +0000
Message-ID: <490997.rc2814337605@nixpkgs.nixlore.dev>
In-Reply-To: <490997.patch.8856b47851f0@nixpkgs.nixlore.dev>
References: <490997@nixpkgs.nixlore.dev> <490997.patch.8856b47851f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490997#discussion_r2814337605
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokstat/package.nix b/pkgs/by-name/to/tokstat/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  postInstall = ''
> +    # Generate shell completions
> +    installShellCompletion --cmd tokstat \
> +      --bash <($out/bin/tokstat --generate bash 2>/dev/null) \
> +      --fish <($out/bin/tokstat --generate fish 2>/dev/null) \
> +      --zsh <($out/bin/tokstat --generate zsh 2>/dev/null)
> +  '';

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    # Generate shell completions
    installShellCompletion --cmd tokstat \
      --bash <($out/bin/tokstat --generate bash 2>/dev/null) \
      --fish <($out/bin/tokstat --generate fish 2>/dev/null) \
      --zsh <($out/bin/tokstat --generate zsh 2>/dev/null)
  '';
```
A nice to have for cross-compilation, not a blocker
