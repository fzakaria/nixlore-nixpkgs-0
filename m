From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mist: add mist and mist-cli packages
Date: Sun, 03 May 2026 11:37:58 +0000
Message-ID: <445764.rc3178050520@nixpkgs.nixlore.dev>
In-Reply-To: <445764.patch.0204fa046217@nixpkgs.nixlore.dev>
References: <445764@nixpkgs.nixlore.dev> <445764.patch.0204fa046217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445764#discussion_r3178050520
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mist-cli/package.nix b/pkgs/by-name/mi/mist-cli/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd mist \
> +      --bash <($out/bin/mist --generate-completion-script bash) \
> +      --fish <($out/bin/mist --generate-completion-script fish) \
> +      --zsh <($out/bin/mist --generate-completion-script zsh)

`postInstall` checks `stdenv.buildPlatform.canExecute stdenv.hostPlatform` even though this derivation uses `stdenvNoCC.mkDerivation`. This adds an extra `stdenv` argument and is inconsistent with other `stdenvNoCC` derivations (e.g. `pkgs/by-name/co/container/package.nix` uses `stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform`). Consider switching the condition to use `stdenvNoCC` and dropping the unused `stdenv` parameter to keep the expression simpler and avoid mixing stdenvs.
