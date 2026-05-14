From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.labgrid: fix test_help under python 3.14
Date: Thu, 14 May 2026 09:06:04 +0000
Message-ID: <518712.rc3240275333@nixpkgs.nixlore.dev>
In-Reply-To: <518712.patch.c4f447187c26@nixpkgs.nixlore.dev>
References: <518712@nixpkgs.nixlore.dev> <518712.patch.c4f447187c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518712#discussion_r3240275333
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -53,6 +54,11 @@ buildPythonPackage rec {
>        url = "https://github.com/Emantor/labgrid/commit/f0b672afe1e8976c257f0adff9bf6e7ee9760d6f.patch";
>        sha256 = "sha256-M7rg+W9SjWDdViWyWe3ERzbUowxzf09c4w1yG3jQGak=";
>      })
> +    # Fix test_help under python 3.14 argparse colored output.
> +    (fetchpatch2 {
> +      url = "https://github.com/labgrid-project/labgrid/commit/417ace60b9dc043767afb312113a02bcb0807b17.patch";

```suggestion
    (fetchpatch {
      url = "https://github.com/labgrid-project/labgrid/commit/417ace60b9dc043767afb312113a02bcb0807b17.patch";
```

or


```suggestion
    (fetchpatch2 {
      url = "https://github.com/labgrid-project/labgrid/commit/417ace60b9dc043767afb312113a02bcb0807b17.patch?full_index=1";
```

(plus hash update)

See https://github.com/NixOS/nixpkgs/blob/d6fa8e7c91a615cf63cc3c1450a613d5f7e5ab87/pkgs/README.md#fetching-patches
