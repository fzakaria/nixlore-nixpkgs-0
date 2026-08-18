From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Switch Prometheus to RFC42
Date: Tue, 18 Aug 2026 05:45:13 +0000
Message-ID: <471743.rc3801343498@nixpkgs.nixlore.dev>
In-Reply-To: <471743.patch.a54eaa129136@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev> <471743.patch.a54eaa129136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743#discussion_r3801343498
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -5,1732 +5,119 @@
> [...]
> +          nativeBuildInputs = [ cfg.package.cli ];
> +        }
> +        ''
> +          ln -s ${file} $out
> +          promtool check config ${lib.optionalString (cfg.checkConfig == "syntax-only") "--syntax-only"} $out
> +        ''
> +    else
> +      file;

Instead of a wrapper, maybe it can be moved to `system.checks`?
