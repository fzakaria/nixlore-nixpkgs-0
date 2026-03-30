From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Mon, 30 Mar 2026 07:17:54 +0000
Message-ID: <497465.rc3007990147@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3007990147
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,247 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
> +      --bash <($out/bin/${finalAttrs.meta.mainProgram} --completions bash) \
> +      --zsh <($out/bin/${finalAttrs.meta.mainProgram} --completions zsh) \
> +      --fish <($out/bin/${finalAttrs.meta.mainProgram} --completions fish)

```suggestion
    for shell in bash fish zsh; do
      installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
        --"$shell" <(
          "$out"/bin/${finalAttrs.meta.mainProgram} \
            --completions "$shell"
        )
    done
```
