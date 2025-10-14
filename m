From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Tue, 14 Oct 2025 04:07:16 +0000
Message-ID: <428674.rc2427856589@nixpkgs.nixlore.dev>
In-Reply-To: <428674.rc2425529492@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev> <428674.rc2425529492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#discussion_r2427856589
X-GitHub-Login: newAM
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

I prefer not to.  A user is not required, and dynamic users are stateless and do not pollute `/etc/passwd`.  With a quick grep I found 469 instances of dynamic users, and 612 of named users.  `DyanmicUser` is not an abnormal hardening option.
