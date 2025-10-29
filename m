From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Wed, 29 Oct 2025 18:06:26 +0000
Message-ID: <456138.rc2474465370@nixpkgs.nixlore.dev>
In-Reply-To: <456138.rc2473769541@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev> <456138.rc2473769541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#discussion_r2474465370
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -254,6 +254,7 @@ mapAliases {
>    elasticsearch7Plugins = elasticsearchPlugins; # preserve, reason: until v8
>    fetchFromGithub = throw "You meant fetchFromGitHub, with a capital H"; # preserve, reason: common typo
>    fuse2fs = if stdenv.hostPlatform.isLinux then e2fsprogs.fuse2fs else null; # Added 2022-03-27 preserve, reason: convenience, arch has a package named fuse2fs too.
> +  uclibc = uclibc-ng; # preserve, because uclibc-ng can't be used in config string

No, it's the only one of our examples that breaks this way. Look at this snippet:

https://github.com/NixOS/nixpkgs/blob/ddf56acbeb53825b79b82c13a657806774bfd137/lib/systems/examples.nix#L107-L109

The libc is appended as `-uclibc` to the config string. If we append `uclibc-ng`, this will break, because the parser for that string splits on `-` and expects a certain number of fields.
