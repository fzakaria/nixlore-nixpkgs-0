From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Mon, 10 Aug 2026 21:46:11 +0000
Message-ID: <543845.rc3753634270@nixpkgs.nixlore.dev>
In-Reply-To: <543845.patch.366542b7fa7c@nixpkgs.nixlore.dev>
References: <543845@nixpkgs.nixlore.dev> <543845.patch.366542b7fa7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543845#discussion_r3753634270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skggm/default.nix b/pkgs/development/python-modules/skggm/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +        --replace-fail "nose>=1.3.6" "" \
> +        --replace-fail "tabulate==0.7.5" "tabulate>=0.7.5"
> +
> +      substituteInPlace setup.cfg \
> +        --replace-fail "description-file = README.md" "description_file = README.md"
> +
> +      ${lib.optionalString stdenv.hostPlatform.isAarch64 disableAarch64}
> +    '';

```suggestion
  postPatch =
    let

    in
    ''
      substituteInPlace requirements.txt \
        --replace-fail "numpy>=1.12.1, <2.0" "numpy>=1.12.1" \
        --replace-fail "scikit-learn>=1.1.13" "scikit-learn>=1.1.3" \
        --replace-fail "pytest>=2.9.2" "" \
        --replace-fail "nose>=1.3.6" "" \
        --replace-fail "tabulate==0.7.5" "tabulate>=0.7.5"

      substituteInPlace setup.cfg \
        --replace-fail "description-file = README.md" "description_file = README.md"

    '' + lib.optionalString stdenv.hostPlatform.isAarch64 ''
      substituteInPlace setup.py \
        --replace-fail "'-msse2', " ""
    '';
```
