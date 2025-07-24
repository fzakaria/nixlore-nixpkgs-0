From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube-runner: init module
Date: Thu, 24 Jul 2025 12:45:56 +0000
Message-ID: <427007.rc2228420703@nixpkgs.nixlore.dev>
In-Reply-To: <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
References: <427007@nixpkgs.nixlore.dev> <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427007#discussion_r2228420703
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube-runner.nix b/nixos/modules/services/web-apps/peertube-runner.nix
> @@ -0,0 +1,246 @@
> [...]
> +      };
> +    };
> +    users.groups = lib.mkIf (cfg.group == "prunner") {
> +      ${cfg.group} = { };
> +    };
> +  };
> +
> +  meta.maintainers = [ lib.teams.ngi ];

Same as before: must be list of maintainer attrsets, `meta.teams` is not supported here:

```suggestion
  meta.maintainers = lib.teams.ngi.members;
```
