From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Wed, 03 Jun 2026 08:53:28 +0000
Message-ID: <508844.rc3347145550@nixpkgs.nixlore.dev>
In-Reply-To: <508844.rc3347079332@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.rc3347079332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3347145550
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

Good to merge after that though, lgtm otherwise and NixOS VM tests pass. Wow that is a lot of migrations, I see some in there that are at least 10 years old.
