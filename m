From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.30.0 -> 2.0.3; nixos/synthing: fix flags against 2.0
Date: Tue, 26 Aug 2025 21:18:46 +0000
Message-ID: <436432.rc2302167443@nixpkgs.nixlore.dev>
In-Reply-To: <436432.patch.063267b71192@nixpkgs.nixlore.dev>
References: <436432@nixpkgs.nixlore.dev> <436432.patch.063267b71192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436432#discussion_r2302167443
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -896,10 +896,10 @@ in
> [...]
> -              -no-browser \
> -              -gui-address=${if isUnixGui then "unix://" else ""}${cfg.guiAddress} \
> -              -config=${cfg.configDir} \
> -              -data=${cfg.databaseDir} \
> +              --no-browser \
> +              --gui-address=${if isUnixGui then "unix://" else ""}${cfg.guiAddress} \
> +              --config=${cfg.configDir} \
> +              --data=${cfg.databaseDir} \

Might be nice to replace this with something like `lib.escapeShellArgs (lib.cli.toGNUCommandLine { } { ... } ++ cfg.extraFlags)`
