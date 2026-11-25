From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tango-database: add VM test
Date: Wed, 25 Nov 2026 00:57:44 +0000
Message-ID: <578490.rc4688732786@nixpkgs.nixlore.dev>
In-Reply-To: <578490.patch.dbf6726a0571@nixpkgs.nixlore.dev>
References: <578490@nixpkgs.nixlore.dev> <578490.patch.dbf6726a0571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578490#discussion_r4688732786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tango-database.nix b/nixos/tests/tango-database.nix
> @@ -0,0 +1,65 @@
> [...]
> +    postInstall = ''
> +      # persist build/ into the output, so we can run tests later
> +      mkdir -p $out/test-artifacts
> +      cp -r ./. $out/test-artifacts/
> +
> +      find $out/test-artifacts -type f -exec sed -i "s|$NIX_BUILD_TOP/source/build|${test-path-on-vm}|g" {} +
> +    '';
> +  });

This should be in the package, possibly an option to enable it there
