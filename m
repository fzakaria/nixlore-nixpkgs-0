From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Thu, 04 Jun 2026 06:51:43 +0000
Message-ID: <508844.rc3354066912@nixpkgs.nixlore.dev>
In-Reply-To: <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3354066912
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,411 @@
> [...]
> +
> +    pushd ${lib.escapeShellArg cfg.dataDir}
> +    expectedUser=${lib.escapeShellArg cfg.user}
> +    sudo=()
> +    if [[ "$USER" != "$expectedUser" ]]; then
> +      ${
> +        if config.security.sudo.enable then
> +          "sudo+=(${config.security.wrapperDir}/sudo -u $expectedUser -E)"

Slight nitpick but let's double quote expectedUser here and below to avoid expansion.
