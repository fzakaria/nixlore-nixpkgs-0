From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: Add support for LoadCredential
Date: Sun, 01 Mar 2026 19:04:08 +0000
Message-ID: <483135.rc2869671466@nixpkgs.nixlore.dev>
In-Reply-To: <483135.patch.0a20bb485d4f@nixpkgs.nixlore.dev>
References: <483135@nixpkgs.nixlore.dev> <483135.patch.0a20bb485d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483135#discussion_r2869671466
X-GitHub-Login: bjornfor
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

I know this isn't introduced by this patch, but FYI, I'm pretty sure that Linux still leaks shell commands (incl. arguments) to all users on the system, so passing a secret token on the command line like this is not a good idea.
