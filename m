From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-mpd-cli: enable sandbox feature on Linux
Date: Sat, 07 Mar 2026 18:13:54 +0000
Message-ID: <474608.rc2900184679@nixpkgs.nixlore.dev>
In-Reply-To: <474608.patch.d198c904b973@nixpkgs.nixlore.dev>
References: <474608@nixpkgs.nixlore.dev> <474608.patch.d198c904b973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474608#discussion_r2900184679
X-GitHub-Login: NickCao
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

Does `cargoPatches` not work that we have to do all this?
