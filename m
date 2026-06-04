From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Thu, 04 Jun 2026 22:32:46 +0000
Message-ID: <526191.rc3359268891@nixpkgs.nixlore.dev>
In-Reply-To: <526191.patch.8b0c0e7afe0d@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev> <526191.patch.8b0c0e7afe0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#discussion_r3359268891
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losange/package.nix b/pkgs/by-name/lo/losange/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  # Losange will automatically download the required version of `server.js` at runtime.
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PATH : "${lib.makeBinPath [ nodejs ]}"
> +    )
> +  '';
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

This update script doesn't seem to update `cargoHash`. (Try updating from 0.10.0 to 0.10.1.)

Can we use `nix-update-script` instead? It uses [nix-update](https://github.com/Mic92/nix-update) and is usually a safe default.
