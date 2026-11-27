From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wal-g: version update and major refactoring to allow handling of other databases
Date: Fri, 27 Nov 2026 13:05:48 +0000
Message-ID: <497414.rc4719740710@nixpkgs.nixlore.dev>
In-Reply-To: <497414.patch.c0a5becb87dd@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev> <497414.patch.c0a5becb87dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414#discussion_r4719740710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10048,4 +10048,10 @@ with pkgs;
> [...]
>  
>    feishin-web = feishin.override { webVersion = true; };
> +
> +  # Main wal-g package (PostgreSQL) - aliased to wal-g-pg
> +  wal-g = callPackage ../by-name/wa/wal-g-pg/package.nix { };
> +
> +  # MySQL variant
> +  wal-g-mysql = callPackage ../by-name/wa/wal-g-pg/package.nix { mysql = true; };

This should probably be done via .override instead and definitely not be appended to the end
