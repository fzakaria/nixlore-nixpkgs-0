From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensearch-dashboards: init at 3.8.0
Date: Wed, 04 Mar 2026 21:43:00 +0000
Message-ID: <496303.rc2886287189@nixpkgs.nixlore.dev>
In-Reply-To: <496303.patch.805b3b4e03dd@nixpkgs.nixlore.dev>
References: <496303@nixpkgs.nixlore.dev> <496303.patch.805b3b4e03dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496303#discussion_r2886287189
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch-dashboards.nix b/nixos/modules/services/search/opensearch-dashboards.nix
> @@ -0,0 +1,98 @@
> [...]
> +        let
> +          configPath = stateDir + "/opensearch_dashboards.yml";
> +        in
> +        {
> +          ExecStartPre = pkgs.writeShellScript "dashboards-exec-pre" ''
> +            set -euo pipefail
> +            umask u=r,g=,o=
> +            ${utils.genJqSecretsReplacementSnippet cfg.settings configPath}

like other modules which prepare secrets  (  e.g. [`go-neb`]( https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/networking/go-neb.nix#L72) you may need to set `User = "dashboards"` and `chown dashboards ${configPath}`
