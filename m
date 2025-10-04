From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshell: wrap program
Date: Sat, 04 Oct 2025 01:00:10 +0000
Message-ID: <448360.rc2403633064@nixpkgs.nixlore.dev>
In-Reply-To: <448360.patch.611c77912492@nixpkgs.nixlore.dev>
References: <448360@nixpkgs.nixlore.dev> <448360.patch.611c77912492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448360#discussion_r2403633064
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshell/package.nix b/pkgs/by-name/hy/hyprshell/package.nix
> @@ -32,6 +36,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +          hyprland.buildInputs
> +          ++ [
> +            hyprland
> +            pixman
> +          ]
> +        )
> +      }
> +  '';

I built this, and realized it gets double wrapped. Would it be better to leave these args for the gapps wrapper hook to pick up? (if so, remember to drop `makeBinaryWrapper` from inputs up top)

```suggestion
  preFixup = ''
    gappsWrapperArgs+=(
      --prefix PATH : '${lib.makeBinPath [ gcc ]}'
      --prefix CPATH : '${
        lib.makeIncludePath (
          hyprland.buildInputs
          ++ [
            hyprland
            pixman
          ]
        )
      }'
    )
  '';
```
