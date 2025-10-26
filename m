From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pomatez: init at 1.9.0
Date: Sun, 26 Oct 2025 21:11:07 +0000
Message-ID: <455880.rc2464113024@nixpkgs.nixlore.dev>
In-Reply-To: <455880.patch.5ce85efeb2c4@nixpkgs.nixlore.dev>
References: <455880@nixpkgs.nixlore.dev> <455880.patch.5ce85efeb2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455880#discussion_r2464113024
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomatez/package.nix b/pkgs/by-name/po/pomatez/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +      ./0001-disable-auto-update.patch
> +      # The current lockfile doesn't work with yarn "--offline" flag.
> +      # The patch is just the diff after running `yarn install` on clean repo.
> +      ./0002-fixup-yarn-offline.patch
> +      # XXX: This enables nodeIntegration which is insecure, as it disables sandboxing.
> +      # Pomatez upstream pins archaic electron version v18, where node integration is still allowed by default.
> +      # Without this patch, latest electron (which we use) fails loading @pomatez/shareables node module, completely breaking rendering.
> +      ./0003-insecure-enable-node-integration.patch

FWIW, Pomatez is fully offline app (besides the version check that we anyway remove in the other patch). So I think it's okay to leave it like that for now?
