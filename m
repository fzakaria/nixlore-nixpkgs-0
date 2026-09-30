From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-actions-lock: init at 0.2.0
Date: Wed, 30 Sep 2026 14:19:07 +0000
Message-ID: <568617.rc4145614446@nixpkgs.nixlore.dev>
In-Reply-To: <568617.patch.08de4bcce47b@nixpkgs.nixlore.dev>
References: <568617@nixpkgs.nixlore.dev> <568617.patch.08de4bcce47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568617#discussion_r4145614446
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-actions-lock/package.nix b/pkgs/by-name/gh/gh-actions-lock/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  # Avoid versionCheckHook because displaying the version requires the gh command.
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    "$out/bin/${finalAttrs.meta.mainProgram}" --help
> +    runHook postInstallCheck
> +  '';
> +  doInstallCheck = true;

we can probably still use `versionCheckHook` but pass `versionCheckProgramArg = "--help";` also don't use `finalAttrs.meta.mainProgram`. just inline it please
