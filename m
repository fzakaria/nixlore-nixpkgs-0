From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 21 Oct 2025 09:29:28 +0000
Message-ID: <452275.rc2447479596@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2433653166@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2433653166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2447479596
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -1,67 +1,91 @@
> [...]
> -  # This release tarball includes source code for the tree-sitter grammars,
> -  # which is not ordinarily part of the repository.
> -  src = fetchzip {
> -    url = "https://github.com/helix-editor/helix/releases/download/${final.version}/helix-${final.version}-source.tar.xz";
> -    hash = "sha256-Pj/lfcQXRWqBOTTWt6+Gk61F9F1UmeCYr+26hGdG974=";
> -    stripRoot = false;
> -  };
> +    runtimeDir = runCommand "helix-runtime" { } (

> I think that is the point of this PR

Well I expect the total size of the final runtime closure (not the build closure) to be the same (and it is). What I didn't like was the number of derivations in the closure which increased a lot, which means that nix has to substitute a lot of paths, which is slow (especially when you've set multiple caches).

In my latest commit I avoided this by using `runCommand` and doing `cp`. This means that when nix builds from scratch (without substituters) it obviously needs to fetch all the grammars and build them (this is the build closure) but when `grammarFarm` derivation is cached it just substitute it without fetching all grammar's sources.
