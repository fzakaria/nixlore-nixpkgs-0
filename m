From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Sat, 13 Dec 2025 15:45:42 +0000
Message-ID: <449089.rc2616377248@nixpkgs.nixlore.dev>
In-Reply-To: <449089.patch.14e381d071d9@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.patch.14e381d071d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2616377248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -54,20 +96,26 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    # NoKnownLoaderException
> -    "test_invalid_cansas"
> -    "test_data_reader_exception"
> -  ];
> +  disabledTestPaths = [ "test/sascalculator/utest_sas_gen.py::sas_gen_test::test_debye_impl" ];
> +
> +  preCheck = ''
> +    ln -s ${ausaxs}/lib/libausaxs.so src/sas/sascalc/calculator/ausaxs/lib/libausaxs.so

```suggestion
  preCheck = let
   ext = stdenv.hostPlatform.extensions.sharedLibrary;
  in ''
    ln -s ${ausaxs}/lib/libausaxs.${ext} src/sas/sascalc/calculator/ausaxs/lib/libausaxs.${ext}
```
