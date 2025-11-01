From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Sat, 01 Nov 2025 20:01:20 +0000
Message-ID: <446714.rc2483893978@nixpkgs.nixlore.dev>
In-Reply-To: <446714.patch.ebf0c14e73ac@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev> <446714.patch.ebf0c14e73ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#discussion_r2483893978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acli/package.nix b/pkgs/by-name/ac/acli/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      installShellCompletion --cmd acli \
> +        --bash <($out/bin/acli completion bash) \
> +        --fish <($out/bin/acli completion fish) \
> +        --zsh <($out/bin/acli completion zsh)
> +
> +      mkdir -p $out/share/powershell
> +      $out/bin/acli completion powershell > $out/share/powershell/acli.Completion.ps1
> +    ''}

```suggestion
  '' + lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
    installShellCompletion --cmd acli \
      --bash <($out/bin/acli completion bash) \
      --fish <($out/bin/acli completion fish) \
      --zsh <($out/bin/acli completion zsh)

    mkdir -p $out/share/powershell
    $out/bin/acli completion powershell > $out/share/powershell/acli.Completion.ps1
  '' + ''
```
