From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 16:32:54 +0000
Message-ID: <535307.rc3476017857@nixpkgs.nixlore.dev>
In-Reply-To: <535307.patch.026e7e0afc5c@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.patch.026e7e0afc5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3476017857
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freescout.nix b/nixos/modules/services/web-apps/freescout.nix
> @@ -0,0 +1,494 @@
> [...]
> +    '';
> +  });
> +
> +  artisanWrapped = pkgs.writeShellScriptBin "artisan" ''
> +    cd ${datadir}
> +    sudo=exec
> +    if [[ "$USER" != ${user} ]]; then
> +      sudo='exec ${pkgs.sudo}/bin/sudo /run/wrappers/bin/sudo -u ${user}'

I think the `pkgs.sudo` won't work here. i guess `/run/wrappers/bin/sudo` is sufficient?
If you want to be fancy, do `run0`, but I wouldn't add support fo rmultiple of these things these days.
