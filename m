From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmstate: fix install logic to not do a rebuild
Date: Wed, 09 Dec 2026 01:46:58 +0000
Message-ID: <532161.rc4850440922@nixpkgs.nixlore.dev>
In-Reply-To: <532161.patch.e460aa50b691@nixpkgs.nixlore.dev>
References: <532161@nixpkgs.nixlore.dev> <532161.patch.e460aa50b691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532161#discussion_r4850440922
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmstate/package.nix b/pkgs/by-name/nm/nmstate/package.nix
> @@ -40,10 +41,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    ln -s ../target rust/target
> +  # don't use cargoInstallHook's installPhase because the Makefile handles installing both the binaries and the extra files
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # the target location and layout created by cargoBuildHook is different than what the Makefile expects
> +    substituteInPlace Makefile \
> +      --replace-fail 'rust/target/release' 'target/${stdenv.hostPlatform.rust.cargoShortTarget}/release'

nitpick, use `$cargoBuildType` to avoid recompiling in debug builds
```suggestion
    substituteInPlace Makefile \
      --replace-fail 'rust/target/release' "target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType"
```
