From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/k3s: fix undefined variable error
Date: Fri, 01 Aug 2025 20:07:25 +0000
Message-ID: <425690.rc2248787130@nixpkgs.nixlore.dev>
In-Reply-To: <425690.rc2248735572@nixpkgs.nixlore.dev>
References: <425690@nixpkgs.nixlore.dev> <425690.rc2248735572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425690#discussion_r2248787130
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/auto-deploy-charts.nix b/nixos/tests/k3s/auto-deploy-charts.nix
> @@ -78,6 +78,10 @@ import ../make-test-python.nix (
>              disabled = testChart // {
>                enable = false;
>              };
> +            # chart with values set via YAML file
> +            values-file = testChart // {
> +              values = ./k3s-test-chart-values.yaml;

Thank you, that's better
