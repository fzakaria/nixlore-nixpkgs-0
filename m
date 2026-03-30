From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: enable libkrun support when applicable
Date: Mon, 30 Mar 2026 11:18:07 +0000
Message-ID: <504644.rc3009146747@nixpkgs.nixlore.dev>
In-Reply-To: <504644.rc3007942038@nixpkgs.nixlore.dev>
References: <504644@nixpkgs.nixlore.dev> <504644.rc3007942038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504644#discussion_r3009146747
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
> @@ -70,8 +74,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  configureFlags = lib.optionals withLibkrun [
> +    "--with-libkrun"
>    ];
>  
> +  # crun's libkrun integration uses dlopen(), so ensure libkrun is in
> +  # the runtime library search path when invoked as `krun`.
> +  postFixup = lib.optionalString withLibkrun ''

great point! i've patched the files accordingly. i don't think a container runtime would spawn namespaced children without resetting environment variables, but indeed patching the paths are saner.
