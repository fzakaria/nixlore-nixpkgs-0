From: "joaquingatica" <joaquingatica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gulp-cli: init at 3.1.0
Date: Thu, 03 Sep 2026 18:09:30 +0000
Message-ID: <528117.rc3927337017@nixpkgs.nixlore.dev>
In-Reply-To: <528117.rc3817145708@nixpkgs.nixlore.dev>
References: <528117@nixpkgs.nixlore.dev> <528117.rc3817145708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528117#discussion_r3927337017
X-GitHub-Login: joaquingatica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gulp-cli/package.nix b/pkgs/by-name/gu/gulp-cli/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    hash = "sha256-eLorGF/aZwzi+c6sabmgkqvryNtznt3mJVc/Vmfa9aE=";
> +  };
> +
> +  # The published package includes a prebuilt `gulp.1` manpage that is not in
> +  # the git source. The man entry is removed so `npm pack` does not look for it.
> +  patchedPackageJSON = runCommand "package.json" { } ''
> +    ${jq}/bin/jq 'del(.man) | .files |= map(select(. != "gulp.1"))' ${src}/package.json > $out
> +  '';

Updated, thank you very much!
