From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Sun, 05 Oct 2025 13:12:18 +0000
Message-ID: <438725.rc2404479202@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r2404479202
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,114 @@
> [...]
> +            User = "atlantis";
> +            Group = "atlantis";
> +            EnvironmentFile = cfg.environmentFile;
> +            ExecStart = ''
> +              ${cfg.package}/bin/atlantis server ${
> +                lib.concatStringsSep " " (
> +                  lib.mapAttrsToList (name: value: "--${name}='${toString value}'") cfg.serverArgs
> +                )

With the current settings format, you can use this

```suggestion
                ${lib.cli.toGNUCommandLineShell { } cfg.serverArgs}
```
