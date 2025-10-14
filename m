From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Tue, 14 Oct 2025 07:57:37 +0000
Message-ID: <428674.rc2428251816@nixpkgs.nixlore.dev>
In-Reply-To: <428674.rc2425529492@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev> <428674.rc2425529492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#discussion_r2428251816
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

For a nix/nixos beginner, if a "opengist" group existed then they could add their non-root user to that group to access `opengist-home`. But I guess its not important enough to access as of now.

I mean gists are github repos so I don't see why I should only use opengist to create/modify them as opposted to using my own regular text editor setup. But they are a simple copy paste away from the editor, so maybe its fine to not access `opengist-home`.
