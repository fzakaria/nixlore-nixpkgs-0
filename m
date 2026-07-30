From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: Add support for LoadCredential
Date: Thu, 30 Jul 2026 02:40:39 +0000
Message-ID: <483135.rc3679526215@nixpkgs.nixlore.dev>
In-Reply-To: <483135.rc2869671466@nixpkgs.nixlore.dev>
References: <483135@nixpkgs.nixlore.dev> <483135.rc2869671466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483135#discussion_r3679526215
X-GitHub-Login: h7x4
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

[Fixed it upstream](https://gitea.com/gitea/runner/pulls/1076), released in [v2.1.0](https://gitea.com/gitea/runner/releases/tag/v2.1.0), see also https://gitea.com/gitea/runner/pulls/1100 (v2.3.0)
