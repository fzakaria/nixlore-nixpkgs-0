From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Mon, 12 Jan 2026 13:49:40 +0000
Message-ID: <454600.rc2682359182@nixpkgs.nixlore.dev>
In-Reply-To: <454600.patch.dfa76d89eb18@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev> <454600.patch.dfa76d89eb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#discussion_r2682359182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nylon-wg.nix b/nixos/modules/services/networking/nylon-wg.nix
> @@ -0,0 +1,129 @@
> [...]
> +          WorkingDirectory = "%t/nylon-wg";
> +          RuntimeDirectoryMode = "0640";
> +          UMask = "0007";
> +          ExecStartPre = "${sh} -c '{ ${cat} ${nodeBaseCfg} ${
> +            lib.optionalString keyIsPath ("&& " + keyLine)
> +          } ;} > node.yaml'";
> +          ExecStart = "${nylon-wg} run -c ${cfg.centralConfig} -n node.yaml";
> +          ExecStop = "-${rm} -f node.yaml";

Maybe we should put Workdir onto a temporary path like RuntimePath?
