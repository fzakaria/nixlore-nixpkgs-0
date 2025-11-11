From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cryptpad: 2025.6.0 -> 2025.9.0
Date: Tue, 11 Nov 2025 09:57:13 +0000
Message-ID: <460298.rc2513574729@nixpkgs.nixlore.dev>
In-Reply-To: <460298.rc2513100193@nixpkgs.nixlore.dev>
References: <460298@nixpkgs.nixlore.dev> <460298.rc2513100193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460298#discussion_r2513574729
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -179,9 +199,11 @@ buildNpmPackage {
> [...]
> -    # TODO: Patch the new install method to only verify versions;
> -    # patchShebangs --build $out_cryptpad/install-onlyoffice.sh
> -    # $out_cryptpad/install-onlyoffice.sh --accept-license --check --rdfind
> +    patchShebangs --build $out_cryptpad/install-onlyoffice.sh
> +    mkdir -p $out_cryptpad/onlyoffice-conf
> +    # Need to set this to verify older versions - next commit will optimize
> +    echo oldest_needed_version=${oldest_needed_version} > $out_cryptpad/onlyoffice-conf/onlyoffice.properties
> +    $out_cryptpad/install-onlyoffice.sh --accept-license --check --rdfind

The main benefit for me is to ensure the autoupdate script doesn't get away with just bumping the cryptpad hash without updating onlyoffice version(s) as they recommend (I'm not sure how much of a hard require it is, but the build and basic nixos test I wrote certainly won't detect it)
