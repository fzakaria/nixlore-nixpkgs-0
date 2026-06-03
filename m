From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Wed, 03 Jun 2026 09:55:26 +0000
Message-ID: <508844.rc3347522332@nixpkgs.nixlore.dev>
In-Reply-To: <508844.rc3347079332@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.rc3347079332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3347522332
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,411 @@
> [...]
> +    set +a
> +
> +    pushd "${cfg.dataDir}"
> +    sudo=exec
> +    if [[ "$USER" != ${cfg.user} ]]; then
> +      ${
> +        if config.security.sudo.enable then
> +          "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} -E'"

Oh, I see we removed the exec. FWIW I also added that back so we preserve the return value from inventree.
