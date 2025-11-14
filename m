From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option createCommand
Date: Fri, 14 Nov 2025 14:29:46 +0000
Message-ID: <456803.rc2527715641@nixpkgs.nixlore.dev>
In-Reply-To: <456803.patch.628afad9a120@nixpkgs.nixlore.dev>
References: <456803@nixpkgs.nixlore.dev> <456803.patch.628afad9a120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456803#discussion_r2527715641
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -310,6 +315,23 @@ let
> [...]
> +    message = ''
> +      Option borgbackup.jobs.${name}.dumpCommand is required when createCommand
> +      is set to "import-tar".
> +    '';
> +  };
> +
> +  mkCreateCommandImportTarExclusionsAssertion = name: cfg: {
> +    assertion = cfg.createCommand != "import-tar" || (cfg.exclude == [ ] && cfg.patterns == [ ]);

```suggestion
    assertion = cfg.createCommand == "import-tar" -> (cfg.exclude == [ ] && cfg.patterns == [ ]);
