From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.arelle: 2.30.25 -> 2.37.59
Date: Sun, 21 Sep 2025 19:23:03 +0000
Message-ID: <444607.rc2366358499@nixpkgs.nixlore.dev>
In-Reply-To: <444607.patch.b3a2805da041@nixpkgs.nixlore.dev>
References: <444607@nixpkgs.nixlore.dev> <444607.patch.b3a2805da041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444607#discussion_r2366358499
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/test-cli.nix b/pkgs/development/python-modules/arelle/test-cli.nix
> @@ -0,0 +1,117 @@
> [...]
> +    nativeBuildInputs = [ arelle ];
> +  }
> +  ''
> +    # Set up temporary home directory
> +    export HOME=$(mktemp -d)
> +
> +    # Test basic CLI commands work with proper assertions
> +    arelleCmdLine --version --disablePersistentConfig 2>&1 | grep "Arelle(r) 2.37.59" > /dev/null

Just realized: the version number is hardcoded here.
Shouldn't it have been substituted with the actual version?
