From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zennotes-desktop: init at 2.3.0
Date: Tue, 23 Jun 2026 19:10:32 +0000
Message-ID: <531832.rc3462273711@nixpkgs.nixlore.dev>
In-Reply-To: <531832.patch.8321d6f30211@nixpkgs.nixlore.dev>
References: <531832@nixpkgs.nixlore.dev> <531832.patch.8321d6f30211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531832#discussion_r3462273711
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      install -Dm644 $icon $out/share/icons/hicolor/$size/apps/${finalAttrs.pname}.png
> +    done
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${electron}/bin/electron $out/bin/${finalAttrs.pname} \
> +      --add-flags "$out/lib/node_modules/zennotes-monorepo/apps/desktop" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto}}" \
> +      ${lib.optionalString (commandLineArgs != "") "--add-flags ${lib.escapeShellArg commandLineArgs}"}

Please don't perpetuate this, this is not a good API. 
```suggestion
```
