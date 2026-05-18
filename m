From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: build and bundle lrclib-solver
Date: Mon, 18 May 2026 16:54:13 +0000
Message-ID: <521432.rc3260617941@nixpkgs.nixlore.dev>
In-Reply-To: <521432.rc3260272186@nixpkgs.nixlore.dev>
References: <521432@nixpkgs.nixlore.dev> <521432.rc3260272186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521432#discussion_r3260617941
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -45,19 +45,41 @@ let
> [...]
>  
> +  # Very simple bundled rust app.
> +  lrclib-solver = rustPlatform.buildRustPackage {
> +    pname = "lrclib-solver";
> +    inherit version;
> +    # Upstream includes this entire subdirectory in the `.gitignore` currently, so commiting this requires `git add -f`.
> +    # Manually edited paths to be correct for the below src.
> +    # Could also set src to the actual source root and work around in other ways, but this works.

Upstream as of the tauon version currently packaged (and also the just-released v10) does not have any `Cargo.lock`, so we would still need to add it somehow.

They did add one in the commit immediately afterwards, so I might just delay this PR and update the main tauon package to that commit first instead (or, if that one can get merged without a committer, I'll add it using `fetchpatch2` here).
