From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Thu, 06 Aug 2026 10:17:28 +0000
Message-ID: <524225.rc3727903339@nixpkgs.nixlore.dev>
In-Reply-To: <524225.rc3719328191@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.rc3719328191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3727903339
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
> @@ -0,0 +1,188 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    makeWrapper $out/share/antigravity/antigravity $out/bin/antigravity \
> +      --add-flags "--no-sandbox" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> +      ${lib.optionalString (passwordStore != "") "--add-flags --password-store=${passwordStore}"} \
> +      --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
> +      --suffix PATH : /nix/store \

copying from other pr:

PATH pollution reaches every child process. things that readdir PATH eg bash completion, compgen -c, which -a, will enumerate all paths in /nix/store
