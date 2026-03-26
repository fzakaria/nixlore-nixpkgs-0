From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsongrep: init at 0.7.0
Date: Thu, 26 Mar 2026 16:09:45 +0000
Message-ID: <486338.rc2996086462@nixpkgs.nixlore.dev>
In-Reply-To: <486338.rc2990788565@nixpkgs.nixlore.dev>
References: <486338@nixpkgs.nixlore.dev> <486338.rc2990788565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486338#discussion_r2996086462
X-GitHub-Login: ethancedwards8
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

Agreed. I'm mostly indifferent on the loop but using ${meta.mainProgram} is objectively worse
