From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Thu, 20 Nov 2025 03:36:55 +0000
Message-ID: <462164.rc2544223798@nixpkgs.nixlore.dev>
In-Reply-To: <462164.patch.7e5bb170f70d@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev> <462164.patch.7e5bb170f70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#discussion_r2544223798
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -61,32 +64,69 @@ rec {
> [...]
> +      gnugrep
> +      jq
> +    ];
> +  };
> +  nix-prefetch-git = mkPrefetchScript {
> +    tool = "git";
> +    src = ../../../build-support/fetchgit/nix-prefetch-git;
> +    shell = bash;

Unlike Mercurial, this requires a non-trivial refactor would be required here since the Git script specifically used several Bashisms
