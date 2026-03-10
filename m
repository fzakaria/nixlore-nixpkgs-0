From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Tue, 10 Mar 2026 14:43:15 +0000
Message-ID: <496325.rc2912284947@nixpkgs.nixlore.dev>
In-Reply-To: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r2912284947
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

is `cat` something available always or do we need to reference it with something like `${lib.getExe' pkgs.coreutils "cat"}`?
