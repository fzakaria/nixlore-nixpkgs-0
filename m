From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadow: enable upstream system tests
Date: Thu, 02 Jul 2026 18:51:03 +0000
Message-ID: <519044.rc3515441212@nixpkgs.nixlore.dev>
In-Reply-To: <519044.patch.6d97e51b7c90@nixpkgs.nixlore.dev>
References: <519044@nixpkgs.nixlore.dev> <519044.patch.6d97e51b7c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519044#discussion_r3515441212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/shadow/system.nix b/nixos/tests/shadow/system.nix
> @@ -0,0 +1,242 @@
> [...]
> +    ];
> +    postInstall = ''
> +      rm -f $out/lib/python*/site-packages/requirements.txt
> +    '';
> +  };
> +
> +  # Create a derivation for the shadow test framework
> +  shadowTestFramework = pkgs.python3Packages.buildPythonPackage {

We should build this in the package and expose it in passthru
