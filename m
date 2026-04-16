From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plakar: fix build by using buildGo125Module; install manpages
Date: Thu, 16 Apr 2026 17:40:59 +0000
Message-ID: <510533.rc3095211409@nixpkgs.nixlore.dev>
In-Reply-To: <510533.rc3092948588@nixpkgs.nixlore.dev>
References: <510533@nixpkgs.nixlore.dev> <510533.rc3092948588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510533#discussion_r3095211409
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -31,10 +36,15 @@ buildGoModule (finalAttrs: {
> [...]
>          "TestBTreeScanPebble"
> +        "TestExecuteCmdServerDefault"
>        ];
>      in
>      [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
>  
> +  postInstall = ''
> +    installManPage $(find $src -regex '.*\.[0-9]$')

Unfortunately yes, @SuperSandro2000, the [upstream `Makefile` does something similar](https://github.com/PlakarKorp/plakar/blob/main/Makefile#L21-L22)

`find . -regex '.*\.[0-9]$'`
```
./plakar-query.7
./subcommands/cat/plakar-cat.1
./subcommands/ui/plakar-ui.1
./subcommands/locate/plakar-locate.1
./subcommands/diag/plakar-diag.1
./subcommands/archive/plakar-archive.1
./subcommands/config/plakar-source.1
./subcommands/config/plakar-policy.1
./subcommands/config/plakar-destination.1
./subcommands/config/plakar-store.1
./subcommands/digest/plakar-digest.1
./subcommands/scheduler/plakar-scheduler.1
./subcommands/diff/plakar-diff.1
./subcommands/server/plakar-server.1
./subcommands/ptar/plakar-ptar.1
./subcommands/dup/plakar-dup.1
./subcommands/info/plakar-info.1
./subcommands/version/plakar-version.1
./subcommands/mount/plakar-mount.1
./subcommands/maintenance/plakar-maintenance.1
./subcommands/prune/plakar-prune.1
./subcommands/ls/plakar-ls.1
./subcommands/sync/plakar-sync.1
./subcommands/service/plakar-service.1
./subcommands/backup/plakar-backup.1
./subcommands/create/plakar-create.1
./subcommands/restore/plakar-restore.1
./subcommands/check/plakar-check.1
./subcommands/rm/plakar-rm.1
./subcommands/login/plakar-logout.1
./subcommands/login/plakar-login.1
./subcommands/login/plakar-token.1
./subcommands/pkg/plakar-pkg-build.1
./subcommands/pkg/plakar-pkg-add.1
./subcommands/pkg/plakar-pkg-recipe.yaml.5
./subcommands/pkg/plakar-pkg-rm.1
./subcommands/pkg/plakar-pkg-manifest.yaml.5
./subcommands/pkg/plakar-pkg-create.1
./subcommands/pkg/plakar-pkg-show.1
./plakar.1
```
