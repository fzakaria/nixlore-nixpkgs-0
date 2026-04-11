From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Sat, 11 Apr 2026 19:59:51 +0000
Message-ID: <428742.rc3068523289@nixpkgs.nixlore.dev>
In-Reply-To: <428742.rc3066846510@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.rc3066846510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r3068523289
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,108 +1,200 @@
> [...]
> +    zip -0Xqr ../electron.zip .
> +    popd
> +
> +    rm -r electron-dist
> +
> +    substituteInPlace node_modules/electron-packager/src/index.js \
> +      --replace-fail "await this.getElectronZipPath(downloadOpts)" "\"$(pwd)/electron.zip\""
> +  '';

Not quite, I had to pass `electronVersion` since `${electron.version}` != `$(jq -r .devDependencies.electron package.json)`. But thanks for the pointer!
