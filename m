From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-mpd-cli: enable sandbox feature on Linux
Date: Sun, 08 Mar 2026 00:49:16 +0000
Message-ID: <474608.rc2900924693@nixpkgs.nixlore.dev>
In-Reply-To: <474608.rc2900184679@nixpkgs.nixlore.dev>
References: <474608@nixpkgs.nixlore.dev> <474608.rc2900184679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474608#discussion_r2900924693
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
> @@ -33,11 +46,30 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    if [[ "$patchedVersion" != "$originalVersion" ]]; then
> +      echo "error: dash-mpd-rs-patched should be $originalVersion, not $patchedVersion!"
> +      exit 1
> +    fi
> +  '';
> +
> +  # Use a patched version of the dash-mpd-rs crate to allow /nix in the sandbox.
> +  patches = [ ./use-patched-dash-mpd-rs.patch ];

`cargoPatches` doesn't work since we need to patch the derivation itself (it's for patching the lockfile), but I didn't realize that the dependencies were copied to a writable directory (`$cargoDepsCopy`). I updated the derivation to patch the crate under `$cargoDepsCopy`, which is much simpler.
