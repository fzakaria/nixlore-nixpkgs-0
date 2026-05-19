From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: simplified wrapping
Date: Tue, 19 May 2026 06:17:48 +0000
Message-ID: <521733.rc3264079205@nixpkgs.nixlore.dev>
In-Reply-To: <521733.rc3264032174@nixpkgs.nixlore.dev>
References: <521733@nixpkgs.nixlore.dev> <521733.rc3264032174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521733#discussion_r3264079205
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

The binary wrapper could theoretically be made to work by wrapping open instead. Note that in this case the arguments must be as before, e.g.:

```
makeBinaryWrapper open "$out/bin/wesnoth${suffix}" --add-flag "-na" --add-flag "$app_bundle" --add-flag "--args"
```

I haven't tested this though, and it doesn't provide much value due to the limited use case of the convenience script.
