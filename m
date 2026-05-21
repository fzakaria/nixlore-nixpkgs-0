From: "mkannwischer" <mkannwischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slothy: init at 0.2.0
Date: Thu, 21 May 2026 00:18:56 +0000
Message-ID: <518986.rc3277895735@nixpkgs.nixlore.dev>
In-Reply-To: <518986.rc3276615921@nixpkgs.nixlore.dev>
References: <518986@nixpkgs.nixlore.dev> <518986.rc3276615921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518986#discussion_r3277895735
X-GitHub-Login: mkannwischer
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

I think that does not work because or-tools is currently setup as multi-output package and propagatedBuildInputs doesn't make it into the python output. The cleaner fix would be to factor out the python package into a separate package in `pkgs/development/python-modules/ortools/` and use propagatedBuildInputs there.

I tried to make the minimal change to make it work, but I'm happy to factor it out if that is prefered.

/cc @andersk
