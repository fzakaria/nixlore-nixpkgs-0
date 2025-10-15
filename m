From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Wed, 15 Oct 2025 19:22:19 +0000
Message-ID: <452275.rc2433696989@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2433653166@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2433653166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2433696989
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

Yeah not a bad idea, will investigate if I can use it. Otherwise there is also `linkFarm` but as I wrote above using links will increase the runtime closure a lot.
