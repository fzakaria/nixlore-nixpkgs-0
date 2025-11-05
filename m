From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringracers: darwin support
Date: Wed, 05 Nov 2025 21:44:23 +0000
Message-ID: <458891.rc2496283132@nixpkgs.nixlore.dev>
In-Reply-To: <458891.patch.0ccfc57fff2e@nixpkgs.nixlore.dev>
References: <458891@nixpkgs.nixlore.dev> <458891.patch.0ccfc57fff2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458891#discussion_r2496283132
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringracers/package.nix b/pkgs/by-name/ri/ringracers/package.nix
> @@ -78,22 +78,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      runHook preInstall
> +
> +      mkdir -p $out/Applications
> +      cp -r bin/ringracers.app $out/Applications/
> +
> +      wrapProgram $out/Applications/ringracers.app/Contents/MacOS/ringracers \

IIRC shell wrappers cause issues in some darwin scenarios, so the nativeBuildInput should be changed to `makeBinaryWrapper` (which also works fine on Linux, so it doesn't have to be conditional)
