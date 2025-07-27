From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixseparatedebuginfod2: init package and module
Date: Sun, 27 Jul 2025 18:10:31 +0000
Message-ID: <428845.rc2234081808@nixpkgs.nixlore.dev>
In-Reply-To: <428845.patch.ca548d4da903@nixpkgs.nixlore.dev>
References: <428845@nixpkgs.nixlore.dev> <428845.patch.ca548d4da903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428845#discussion_r2234081808
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/nixseparatedebuginfod.nix b/nixos/modules/services/development/nixseparatedebuginfod.nix
> @@ -101,14 +101,6 @@ in
> [...]
> -    environment.systemPackages = [
> -      # valgrind support requires debuginfod-find on PATH
> -      (lib.getBin pkgs.elfutils)
> -    ];
> -
> -    environment.etc."gdb/gdbinit.d/nixseparatedebuginfod.gdb".text = "set debuginfod enabled on";
> -
> +    environment.debuginfodServers = [ "http://${url}" ];

```suggestion
    environment.debuginfodServers = lib.mkDefault [ "http://${url}" ];
```

Setting this should overwrite the values, so that you can upgrade to https even when run locally.
