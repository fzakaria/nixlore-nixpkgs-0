From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpi-imager: support aarch64-darwin
Date: Fri, 13 Mar 2026 23:33:28 +0000
Message-ID: <499700.rc2934209525@nixpkgs.nixlore.dev>
In-Reply-To: <499700.patch.49ed40ab0ed6@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev> <499700.patch.49ed40ab0ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700#discussion_r2934209525
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
> @@ -20,114 +21,179 @@
> [...]
> -        echo "our lsblk has --json support but it doesn't work in our sandbox"
> +    preFixup =
> +      lib.optionalString stdenv.hostPlatform.isLinux ''
> +        qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +      ''
> +      + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +        wrapQtApp "$out/Applications/rpi-imager.app/Contents/MacOS/rpi-imager"
> +        makeQtWrapper "$out/Applications/rpi-imager.app/Contents/MacOS/rpi-imager" "$out/bin/rpi-imager"

`wrapQtApp` wraps the in-bundle executable in place (moving the original to a hidden `.<name>-wrapped` file) and then `makeQtWrapper` wraps that already-wrapped script again. To avoid wrapper-on-wrapper indirection, consider either symlinking `$out/bin/rpi-imager` to the wrapped in-bundle executable, or point `makeQtWrapper` at the hidden `.$(basename)-wrapped` target created by `wrapQtApp`.
