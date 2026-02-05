From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tirith: init at 0.1.8
Date: Thu, 05 Feb 2026 16:38:35 +0000
Message-ID: <486700.rc2770110491@nixpkgs.nixlore.dev>
In-Reply-To: <486700.patch.ca61733a2ecd@nixpkgs.nixlore.dev>
References: <486700@nixpkgs.nixlore.dev> <486700.patch.ca61733a2ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486700#discussion_r2770110491
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    # requires a fully functional shell environment, generating init scripts needs a patch under nix to work at build time
> +    "--skip=init_bash_output"
> +    "--skip=init_zsh_output"
> +  ];
> +
> +  nativeBuildInputs = lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +    installShellFiles
> +    versionCheckHook

sorry, not quite: https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
