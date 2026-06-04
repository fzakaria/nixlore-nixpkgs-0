From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Thu, 04 Jun 2026 02:35:32 +0000
Message-ID: <508844.rc3353078408@nixpkgs.nixlore.dev>
In-Reply-To: <508844.rc3347079332@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.rc3347079332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3353078408
X-GitHub-Login: kurogeek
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

Ahh, got it added it back.
