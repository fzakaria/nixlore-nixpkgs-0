From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blosc2: disable tests that generate excess threads
Date: Thu, 15 Jan 2026 00:07:12 +0000
Message-ID: <480209.rc2692496314@nixpkgs.nixlore.dev>
In-Reply-To: <480209.patch.01c5794095e6@nixpkgs.nixlore.dev>
References: <480209@nixpkgs.nixlore.dev> <480209.patch.01c5794095e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480209#discussion_r2692496314
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
> @@ -76,6 +76,14 @@ buildPythonPackage rec {
>    ]
>    ++ lib.optionals runTorchTests [ torch ];
>  
> +  pytestFlags = [
> +    "--ignore=tests/test_tensor.py"
> +  ];

Why not adding this one in `disabledTestPaths`?
