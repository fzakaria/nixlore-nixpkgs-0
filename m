From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.buildRPackage: don't depend on pname for stripping
Date: Tue, 13 Oct 2026 07:31:40 +0000
Message-ID: <570833.rc4255889647@nixpkgs.nixlore.dev>
In-Reply-To: <570833.rc4252123274@nixpkgs.nixlore.dev>
References: <570833@nixpkgs.nixlore.dev> <570833.rc4252123274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570833#discussion_r4255889647
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
> @@ -102,11 +102,14 @@ stdenv.mkDerivation (
> [...]
> -      "library/${attrs.pname}/libs"
> -      # Note: this is non-standard, but some packages do place binaries here via custom install logic (e.g. via install.libs.R)
> -      "library/${attrs.pname}/bin"
> -    ];
> +    preFixup = ''
> +      for path in "$out"/library/*; do
> +        pkg_name="$(basename "$path")"
> +        stripDebugList+=("library/$pkg_name/libs" "library/$pkg_name/bin")

AFAICT it's working.
Bash variable expansion is weird, if you just do `$stripDebugList`, it's only gonna show the first element.
You can do `${stripDebugList[@]}` instead. (you have to escape `$` with `''$` when in a nix context)

If you look at the last few line of the logs, do you see both paths being stripped?
