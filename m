From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 19 Oct 2026 08:09:44 +0000
Message-ID: <569770.rc4311590880@nixpkgs.nixlore.dev>
In-Reply-To: <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.patch.5253ee8797e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4311590880
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -104,116 +106,89 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      wrapArgs+=(--prefix PATH : ${lib.makeBinPath [ sysctl ]})
> +    ''}
> +    ${lib.optionalString waylandSupport ''
> +      wrapArgs+=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ wayland ]})
> +    ''}
> +
> +    wrapProgram $out/bin/opencode "''${wrapArgs[@]}"

Optional: could be shortened to 


```suggestion
    wrapProgram $out/bin/opencode \
      --run '
        case "$1" in
          update|upgrade|uninstall)
            echo "$0 $1 is unsupported when OpenCode is installed through Nixpkgs; update or remove it through your Nix profile or configuration." >&2
            exit 1
            ;;
        esac
        ' \
      --set OPENCODE_DISABLE_AUTOUPDATE true \
      --suffix PATH : ${lib.makeBinPath [ ripgrep ]} \
    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
      --prefix PATH : ${lib.makeBinPath [ sysctl ]}
    ''} \
    ${lib.optionalString waylandSupport ''
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ wayland ]}
    ''}
```

This also prevents users from executing commands like `update`, `upgrade`, and `uninstall`. Though, you would need to use `makeWrapper` instead.
