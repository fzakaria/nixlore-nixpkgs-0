From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cryptpad: 2025.6.0 -> 2025.9.0
Date: Tue, 11 Nov 2025 07:15:36 +0000
Message-ID: <460298.rc2513100193@nixpkgs.nixlore.dev>
In-Reply-To: <460298.patch.cb5483a8061d@nixpkgs.nixlore.dev>
References: <460298@nixpkgs.nixlore.dev> <460298.patch.cb5483a8061d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460298#discussion_r2513100193
X-GitHub-Login: eljamm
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

Why do we need to [`--check`](https://github.com/cryptpad/cryptpad/blob/0dd3c1f53d56dffb06651b86ead6b9b387920173/install-onlyoffice.sh#L207C7-L209) the commits?
