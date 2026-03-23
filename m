From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensearch-dashboards: init at 3.8.0
Date: Mon, 23 Mar 2026 16:17:06 +0000
Message-ID: <496303.rc2976088988@nixpkgs.nixlore.dev>
In-Reply-To: <496303.rc2886270298@nixpkgs.nixlore.dev>
References: <496303@nixpkgs.nixlore.dev> <496303.rc2886270298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496303#discussion_r2976088988
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch-dashboards.nix b/nixos/modules/services/search/opensearch-dashboards.nix
> @@ -0,0 +1,98 @@
> [...]
> +        {
> +          ExecStartPre = pkgs.writeShellScript "dashboards-exec-pre" ''
> +            set -euo pipefail
> +            umask u=r,g=,o=
> +            ${utils.genJqSecretsReplacementSnippet cfg.settings configPath}
> +          '';
> +          ExecStart =
> +            "${cfg.package}/bin/opensearch-dashboards" + " --config ${configPath}" + " --path.data ${stateDir}";

Good point, it wasn't my addition, but I've fixed it now.
