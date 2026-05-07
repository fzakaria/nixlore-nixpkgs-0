From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amd-aiter: init at 0.1.11-post1
Date: Thu, 07 May 2026 11:31:47 +0000
Message-ID: <499014.rc3201081731@nixpkgs.nixlore.dev>
In-Reply-To: <499014.patch.c842253ddda3@nixpkgs.nixlore.dev>
References: <499014@nixpkgs.nixlore.dev> <499014.patch.c842253ddda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499014#discussion_r3201081731
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amd-aiter/default.nix b/pkgs/development/python-modules/amd-aiter/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +            print('JIT compile of ${moduleName} finished')
> +            "
> +            touch $out
> +          '';
> +    in
> +    {
> +      jit-module-opus-sort = mkJitTest "opus-sort" "module_moe_sorting_opus";
> +      jit-module-mhc = mkJitTest "mhc" "module_mhc";

`module_mhc` fails? when run via `nix-build --attr pkgs.pkgsRocm.python3Packages.amd-aiter.passthru.tests` with what appears to be this error:

```
> /nix/store/99a0jqvxwzxraliyqv5yp8ny4darsvh7-python3-3.13.12-env/lib/python3.13/site-packages/aiter_meta/csrc/include/aiter_hip_common.h:5:10: fatal error: 'ck_tile/core.hpp' file not found
>     5 | #include "ck_tile/core.hpp"
>       |          ^~~~~~~~~~~~~~~~~~
```
Please let me know if there's a way to run the test that should succeed.
