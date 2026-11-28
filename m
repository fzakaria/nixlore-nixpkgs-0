From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidcraft: init at 0.51.2
Date: Sat, 28 Nov 2026 13:37:33 +0000
Message-ID: <573809.rc4727225808@nixpkgs.nixlore.dev>
In-Reply-To: <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
References: <573809@nixpkgs.nixlore.dev> <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573809#discussion_r4727225808
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    wrapProgram $out/bin/solidcraft \
> +      --suffix PATH : "${lib.makeBinPath [ zenity ]}"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +

nativeInstallCheckInputs = [ versionCheckHook ];
doInstallCheck = true;
