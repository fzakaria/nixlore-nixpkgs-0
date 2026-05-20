From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slothy: init at 0.2.0
Date: Wed, 20 May 2026 19:28:54 +0000
Message-ID: <518986.rc3276615921@nixpkgs.nixlore.dev>
In-Reply-To: <518986.patch.ca06979777e8@nixpkgs.nixlore.dev>
References: <518986@nixpkgs.nixlore.dev> <518986.patch.ca06979777e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518986#discussion_r3276615921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -225,6 +227,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    mkdir -p $python/nix-support
> +    for dep in \
> +      ${python3.pkgs.numpy} \
> +      ${python3.pkgs.pandas} \
> +      ${python3.pkgs.immutabledict} \
> +      ${python-protobuf'}; do
> +      echo "$dep"
> +    done >> $python/nix-support/propagated-build-inputs

Why are we not using propagatedBuildInputs instead?
