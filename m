From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Mon, 13 Apr 2026 17:56:32 +0000
Message-ID: <509346.rc3074844858@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3074844858
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +        set -a
> +        source ${environmentFile}
> +        ${optionalString (cfg.environmentFile != null) "source ${cfg.environmentFile}"}
> +        set +a
> +        ${loadSecrets}
> +        sudo=exec
> +        if [[ "$USER" != "${cfg.user}" ]]; then
> +          sudo="${config.security.wrapperDir}/sudo -E -u ${cfg.user}"

I'd recommend using an [array for a command](https://mywiki.wooledge.org/BashFAQ/050) like this, to avoid any future escaping/quoting issues.
