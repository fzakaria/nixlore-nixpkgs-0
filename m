From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsongrep: init at 0.7.0
Date: Sat, 28 Mar 2026 21:31:54 +0000
Message-ID: <486338.rc3005353259@nixpkgs.nixlore.dev>
In-Reply-To: <486338.rc2990788565@nixpkgs.nixlore.dev>
References: <486338@nixpkgs.nixlore.dev> <486338.rc2990788565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486338#discussion_r3005353259
X-GitHub-Login: futile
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

Let's get rid of `mainProgram` and inline `jg` instead, then this can be merged. That way "perfect" does not become the enemy of "good enough" here, and we can save the maintainers some time and headache. @yzhou216 can you make the change to inline `jg` instead of `${meta.mainProgram}`? Thank you for your work on this PR!
