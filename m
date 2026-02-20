From: "rwyattwalker" <rwyattwalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Fri, 20 Feb 2026 21:59:58 +0000
Message-ID: <488750.rc2835269347@nixpkgs.nixlore.dev>
In-Reply-To: <488750.rc2830846828@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.rc2830846828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2835269347
X-GitHub-Login: rwyattwalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/elastic-agent.nix b/nixos/modules/services/monitoring/elastic-agent.nix
> @@ -0,0 +1,153 @@
> [...]
> +      preStart = ''
> +
> +        if [ -f ${stateDir}/fleet.enc ]; then
> +          echo "elastic-agent:already enrolled (fleet.enc exists), skipping enrollment."
> +          exit 0
> +        fi
> +
> +        cp -f ${elasticConfig} ${stateDir}/elastic-agent.yml

Updated to use tmpfiles
