From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Tue, 10 Mar 2026 23:29:26 +0000
Message-ID: <496325.rc2915041705@nixpkgs.nixlore.dev>
In-Reply-To: <496325.rc2912284947@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.rc2912284947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r2915041705
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,299 @@
> [...]
> +
> +                      if [ ! -e "$INSTANCE_DIR/.runner" ] || [ "$LABELS_WANTED_HASH" != "$LABELS_CURRENT_HASH" ]; then
> +                        rm -vf "$INSTANCE_DIR/.runner" || true
> +
> +                        ${cfg.package}/bin/forgejo-runner register \
> +                          --no-interactive \
> +                          --instance ${escapeShellArg instance.url} \
> +                          --token "$(cat "$CREDENTIALS_DIRECTORY/TOKEN")" \

Awesome thanks, I thought it might be but I didn't know if there were any edge cases.
