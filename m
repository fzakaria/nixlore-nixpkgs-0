From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option createCommand
Date: Fri, 14 Nov 2025 14:28:05 +0000
Message-ID: <456803.rc2527710229@nixpkgs.nixlore.dev>
In-Reply-To: <456803.patch.628afad9a120@nixpkgs.nixlore.dev>
References: <456803@nixpkgs.nixlore.dev> <456803.patch.628afad9a120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456803#discussion_r2527710229
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -310,6 +315,23 @@ let
>      '';
>    };
>  
> +  mkCreateCommandImportTarDumpCommandAssertion = name: cfg: {
> +    assertion = cfg.createCommand != "import-tar" || cfg.dumpCommand != null;

```suggestion
    assertion = cfg.createCommand == "import-tar" -> cfg.dumpCommand != null;
```
is logically equivalent but much more readable
