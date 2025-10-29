From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Wed, 29 Oct 2025 15:21:07 +0000
Message-ID: <456138.rc2473769541@nixpkgs.nixlore.dev>
In-Reply-To: <456138.patch.1d4ca026bcc5@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev> <456138.patch.1d4ca026bcc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#discussion_r2473769541
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -254,6 +254,7 @@ mapAliases {
>    elasticsearch7Plugins = elasticsearchPlugins; # preserve, reason: until v8
>    fetchFromGithub = throw "You meant fetchFromGitHub, with a capital H"; # preserve, reason: common typo
>    fuse2fs = if stdenv.hostPlatform.isLinux then e2fsprogs.fuse2fs else null; # Added 2022-03-27 preserve, reason: convenience, arch has a package named fuse2fs too.
> +  uclibc = uclibc-ng; # preserve, because uclibc-ng can't be used in config string

Commit message says:

>  uclibc: bring back alias. This was removed recently when cleaning up aliases, but it breaks `pkgsCross.ben_nanonote`.

Is this just the first cross that breaks in alphabetical order? I'm having trouble seeing what about `ben_nanonote` impacts `uclibc`.
