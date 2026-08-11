From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: add networkRetries option for network probing
Date: Tue, 11 Aug 2026 18:53:25 +0000
Message-ID: <551578.rc3760829692@nixpkgs.nixlore.dev>
In-Reply-To: <551578.patch.07ebf5fe5c61@nixpkgs.nixlore.dev>
References: <551578@nixpkgs.nixlore.dev> <551578.patch.07ebf5fe5c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551578#discussion_r3760829692
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -237,7 +249,49 @@ in
> [...]
> +
> +                for ((current_retries = 1; current_retries <= max_retries; current_retries++)); do
> +                  if ${
> +                    if cfg.flake != null then
> +                      "nix --extra-experimental-features 'nix-command flakes' flake metadata ${lib.escapeShellArg (lib.head (lib.splitString "#" cfg.flake))}"
> +                    else
> +                      "curl --fail --location ${
> +                        if cfg.channel != null then lib.escapeShellArg cfg.channel else "https://channels.nixos.org"

This does not forward `cfg.flags`, which may be required for access resolutions. The `curl` resolution also does not inherit any critical `nix.conf(5)` settings.
