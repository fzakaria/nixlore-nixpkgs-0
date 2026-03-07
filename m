From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: Add support for LoadCredential
Date: Sat, 07 Mar 2026 13:33:18 +0000
Message-ID: <483135.rc2899737168@nixpkgs.nixlore.dev>
In-Reply-To: <483135.rc2869671466@nixpkgs.nixlore.dev>
References: <483135@nixpkgs.nixlore.dev> <483135.rc2869671466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483135#discussion_r2899737168
X-GitHub-Login: dvaerum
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

It does expose the token to the command line (aka `ps`) for everyone to see (even if it is only brief), unless you are isolated to a different namespace, from what I know. But what do you suggest as a solution? Do you know of an environment variable that could be set or something else? I am open for suggestions, but just pointing stuff out without suggestions for improvements is not really helpful.
