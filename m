From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 25 Jul 2026 12:15:14 +0000
Message-ID: <515744.rc3650148143@nixpkgs.nixlore.dev>
In-Reply-To: <515744.patch.c7058321aa70@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.patch.c7058321aa70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3650148143
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    "$out"/bin/comfyui --cpu --quick-test-for-ci
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru = {
> +    inherit python pythonEnv;
> +    updateScript = nix-update-script { };

This may only generate noise. A typical comfyui release may or may not bump any number of comfyui sub-project dependencies and those dependency bumps usually don't update to the latest released version.
