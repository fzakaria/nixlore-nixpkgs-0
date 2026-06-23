From: "justkrysteq" <justkrysteq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zennotes-desktop: init at 2.3.0
Date: Tue, 23 Jun 2026 20:19:13 +0000
Message-ID: <531832.rc3462677225@nixpkgs.nixlore.dev>
In-Reply-To: <531832.rc3462273711@nixpkgs.nixlore.dev>
References: <531832@nixpkgs.nixlore.dev> <531832.rc3462273711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531832#discussion_r3462677225
X-GitHub-Login: justkrysteq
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

Could you explain why that's the case?

I mean, it's used [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/br/brave/make-brave.nix#L276) and I make use of that in my config, so I'm quite curious.
