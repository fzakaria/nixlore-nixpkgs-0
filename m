From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: simplified wrapping
Date: Tue, 19 May 2026 06:06:05 +0000
Message-ID: <521733.rc3264032174@nixpkgs.nixlore.dev>
In-Reply-To: <521733.patch.6389d2fadb59@nixpkgs.nixlore.dev>
References: <521733@nixpkgs.nixlore.dev> <521733.patch.6389d2fadb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521733#discussion_r3264032174
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
> @@ -110,25 +111,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # Symlinking the game binary is unsifficient as it would be unable to
>      # find the bundle resources
> -    cat << EOF > "$out/bin/wesnoth${suffix}"
> -    #!${stdenvNoCC.shell}
> -    open -na "$app_bundle" --args "\$@"
> -    EOF
> -    chmod +x "$out/bin/wesnoth${suffix}"
> +    makeBinaryWrapper "$app_bundle/Contents/MacOS/wesnoth${suffix}" "$out/bin/wesnoth${suffix}"

That won't work. The shell script is needed because the binary _must_ be inside the app bundle.

Note that the shell script does not call the app's binary but the app bundle itself through `open`.

In general the shell script is only a convenience tool to make this package runnable through `nix run`.
