From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wal-g: version update and major refactoring to allow handling of other databases
Date: Sat, 07 Mar 2026 06:39:35 +0000
Message-ID: <497414.rc2899124400@nixpkgs.nixlore.dev>
In-Reply-To: <497414.patch.c0a5becb87dd@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev> <497414.patch.c0a5becb87dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414#discussion_r2899124400
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wal-g-pg/package.nix b/pkgs/by-name/wa/wal-g-pg/package.nix
> @@ -8,54 +8,102 @@
> [...]
> +        description = "Archival restoration tool for MySQL";
> +        mainProgram = "wal-g-mysql";
> +        maintainers = [ ];
> +      };
> +    }
> +  );
> +
> +in

instead of using a let you should probably put this into `all-packages.nix` with three different names, something like:
```
  wal-g-common = callPackage ../by-name/wa/wal-g/package.nix {
    variant = "common";
  };
  wal-g-pg = callPackage ../by-name/wa/wal-g/package.nix {
    variant = "pg";
  };
  wal-g-mysql = callPackage ../by-name/wa/wal-g/package.nix {
    variant = "mysql";
  };
```
and then adapt your derivation accordingly. Because currently also only `wal-g` is exposed through the `pkgs/by-name` pattern. And the other build failure is due to the commit message formatting, see [here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
