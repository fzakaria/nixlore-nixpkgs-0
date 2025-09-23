From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Tue, 23 Sep 2025 08:22:40 +0000
Message-ID: <445238.rc2371550236@nixpkgs.nixlore.dev>
In-Reply-To: <445238.rc2371524209@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.rc2371524209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2371550236
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,293 @@
> [...]
> +        ++ attrValues (mapAttrs (name: value: name + "=" + builtins.toString value) cfg.extraConfig);
> +        EnvironmentFile = cfg.secretsFile;
> +        ExecStartPre =
> +          pkgs.writeShellScript "wanderer-web-start-pre" # bash
> +            ''
> +              ln -sfn ${cfg.package}/share/web ${stateDir}/web
> +            '';
> +        ExecStart = "${pkgs.nodejs}/bin/node build";

Funnily enough, apparently not. I also thought this would be a major issue.

The actual building happens in the build step of the package, this just serves the files 🤷🏼‍♀️
