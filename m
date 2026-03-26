From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-gateway-mesh: init at 4.1.3
Date: Thu, 26 Mar 2026 08:20:19 +0000
Message-ID: <501582.rc2993196272@nixpkgs.nixlore.dev>
In-Reply-To: <501582.patch.0a8686a247b3@nixpkgs.nixlore.dev>
References: <501582@nixpkgs.nixlore.dev> <501582.patch.0a8686a247b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501582#discussion_r2993196272
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix b/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Nit: `meta.platforms` should be set for the reason shown below. Available platforms are listed [here](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix).

https://github.com/NixOS/nixpkgs/blob/1a180b6dbe0f17484fcbd6c639e5a9d9a80256f8/pkgs/README.md?plain=1#L1147
