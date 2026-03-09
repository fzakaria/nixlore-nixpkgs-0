From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: Add support for LoadCredential
Date: Mon, 09 Mar 2026 03:14:24 +0000
Message-ID: <483135.rc2902977448@nixpkgs.nixlore.dev>
In-Reply-To: <483135.rc2869671466@nixpkgs.nixlore.dev>
References: <483135@nixpkgs.nixlore.dev> <483135.rc2869671466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483135#discussion_r2902977448
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -236,33 +237,38 @@ in
> [...]
> -                      --token "$TOKEN" \
> -                      --name ${escapeShellArg instance.name} \
> -                      --labels ${escapeShellArg (concatStringsSep "," instance.labels)} \
> -                      --config ${configFile}
> +                      # perform the registration
> +                      ${cfg.package}/bin/act_runner register --no-interactive \
> +                        --instance ${escapeShellArg instance.url} \
> +                        --token "$TOKEN" \

According to upstream docs this seems to be the only way. This needs to be fixed upstream. Reporting an issue there would be the first step. But this is out of the scope for this PR.
