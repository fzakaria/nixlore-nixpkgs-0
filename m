From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsongrep: init at 0.7.0
Date: Thu, 26 Mar 2026 14:05:20 +0000
Message-ID: <486338.rc2995176324@nixpkgs.nixlore.dev>
In-Reply-To: <486338.rc2990788565@nixpkgs.nixlore.dev>
References: <486338@nixpkgs.nixlore.dev> <486338.rc2990788565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486338#discussion_r2995176324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsongrep/package.nix b/pkgs/by-name/js/jsongrep/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
> +    for shell in bash fish zsh; do
> +      installShellCompletion --cmd jg \
> +        --"$shell" <(
> +          "$out"/bin/${finalAttrs.meta.mainProgram} \
> +            generate shell "$shell"
> +        )
> +    done

It is impossible to have rules for everything or otherwise we become a government.

My main point to change it was that using mainProgram like that has no real benefit and just complicates outside overrides and if the package ever changes than strange things happen which are also hard to debug.
