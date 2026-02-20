From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Fri, 20 Feb 2026 00:49:47 +0000
Message-ID: <488750.rc2830846113@nixpkgs.nixlore.dev>
In-Reply-To: <488750.patch.864d2772e7cf@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.patch.864d2772e7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2830846113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/elastic-agent.nix b/nixos/modules/services/monitoring/elastic-agent.nix
> @@ -0,0 +1,153 @@
> [...]
> +            --path.home ${stateDir} \
> +            --path.config ${stateDir} \
> +            --path.logs ${stateDir}/logs \
> +            --path.socket ${stateDir}/elastic-agent.sock
> +        ''}
> +
> +        ${lib.optionalString cfg.enrollInFleet.enable ''
> +          ${cfg.package}/bin/elastic-agent enroll --delay-enroll \

```suggestion
          ${lib.getExe cfg.package} enroll --delay-enroll \
```
