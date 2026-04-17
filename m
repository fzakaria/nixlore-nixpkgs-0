From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] optiland: init at 0.6.0
Date: Fri, 17 Apr 2026 12:24:00 +0000
Message-ID: <509199.rc3100221909@nixpkgs.nixlore.dev>
In-Reply-To: <509199.rc3092130218@nixpkgs.nixlore.dev>
References: <509199@nixpkgs.nixlore.dev> <509199.rc3092130218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509199#discussion_r3100221909
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optiland/package.nix b/pkgs/by-name/op/optiland/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  # Modelded after `python.buildEnv`'s postBuild
> +  postBuild = ''
> +    # Remove all hidden python executables etc, to leave there only optiland's
> +    # executables
> +    rm -r $out/bin
> +    mkdir $out/bin
> +    cd ${python3Packages.optiland}/bin
> +    for prg in *; do

> Is this just future proofing? This will just wrap `optiland`, right?

Correct, it is based upon the `python3.pkgs.buildEnv` code, and I think it is worth retaining.
