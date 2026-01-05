From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Mon, 05 Jan 2026 10:22:07 +0000
Message-ID: <428674.rc2661000290@nixpkgs.nixlore.dev>
In-Reply-To: <428674.rc2425529492@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev> <428674.rc2425529492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#discussion_r2661000290
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/opengist.nix b/nixos/modules/services/development/opengist.nix
> @@ -0,0 +1,184 @@
> [...]
> +        Type = "simple";
> +        ExecStart = "${lib.getExe cfg.package} --config ${configurationFile}";
> +        Restart = "on-failure";
> +        RestartSec = 300;
> +        EnvironmentFile = cfg.environmentFiles;
> +
> +        # hardening
> +        DynamicUser = true;

`BindPaths` solves this as well. we can close these two threads as resolved. (I can't)
