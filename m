From: "justkrysteq" <justkrysteq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zennotes-desktop: init at 2.3.0
Date: Tue, 23 Jun 2026 20:28:55 +0000
Message-ID: <531832.rc3462730975@nixpkgs.nixlore.dev>
In-Reply-To: <531832.rc3462700031@nixpkgs.nixlore.dev>
References: <531832@nixpkgs.nixlore.dev> <531832.rc3462700031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531832#discussion_r3462730975
X-GitHub-Login: justkrysteq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      --add-flags "$out/lib/node_modules/zennotes-monorepo/apps/desktop"
> +
> +    ${lib.optionalString installCli ''
> +      makeWrapper ${electron_41}/libexec/electron/electron $out/bin/zen \
> +        --set ELECTRON_RUN_AS_NODE 1 \
> +        --add-flags "$out/lib/node_modules/zennotes-monorepo/apps/desktop/out/main/cli.js"
> +    ''}
> +

It's not installed by default when installing the app, so that's why I did it in the first place. There's no other reason besides that.
