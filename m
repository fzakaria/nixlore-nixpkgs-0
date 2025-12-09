From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Tue, 09 Dec 2025 22:51:51 +0000
Message-ID: <459254.rc2604623556@nixpkgs.nixlore.dev>
In-Reply-To: <459254.patch.b19a7ee9d6c6@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev> <459254.patch.b19a7ee9d6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#discussion_r2604623556
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -94,7 +94,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>      outputHashMode = "recursive";
>      outputHashAlgo = "sha256";
> -    outputHash = "sha256-gnCPcp+c2dFL+9MJf0JRCQ5E95/dET1F0ZZAYj/rWq4=";
> +    outputHash = "sha256-Fe/aCn77nVuUc1Bp2TCZHJxe5oh4fwWw9Lj4So89pmE=";

This still suffers from the issue in #468779 (although seemingly at least flarum does not).

Non-WSL:
```
> git rev-parse HEAD
3d91a8eea2972b21b1603d84d55f3ca03f64d62d
> git status
On branch push-xuqtymrnmotq
nothing to commit, working tree clean
# Edited pkgs/development/php-packages/composer/default.nix to lib.fakeHash
> md5sum pkgs/development/php-packages/composer/default.nix
1fec43e09724c3cbc6e927b0d704e766  pkgs/development/php-packages/composer/default.nix
> nom-build -A phpPackages.composer.vendor
...
error: hash mismatch in fixed-output derivation '/nix/store/9b40jd74y1bzrak7gn8r14mihmhkhbgl-composer-vendor-2.9.2.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-Fe/aCn77nVuUc1Bp2TCZHJxe5oh4fwWw9Lj4So89pmE=
# Edited the file with this hash, and rebuilt to produce /nix/store/nh5i5f4w7zchb38wdxiwjvcfnddnzzkm-composer-vendor-2.9.2
```

WSL:
```
> git rev-parse HEAD
3d91a8eea2972b21b1603d84d55f3ca03f64d62d
> git status
On branch push-xuqtymrnmotq
nothing to commit, working tree clean
# Edited pkgs/development/php-packages/composer/default.nix to lib.fakeHash
> md5sum pkgs/development/php-packages/composer/default.nix
1fec43e09724c3cbc6e927b0d704e766  pkgs/development/php-packages/composer/default.nix
> nom-build -A phpPackages.composer.vendor
...
error: hash mismatch in fixed-output derivation '/nix/store/9b40jd74y1bzrak7gn8r14mihmhkhbgl-composer-vendor-2.9.2.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-wsWYsfnVCvF34DQySTyUCkplBAEzculJhsi7QtZ4IZU=
...
# Edited the file with this hash, and rebuilt to produce /nix/store/x799f3x189r978i557jxvr4kbs1z2v9l-composer-vendor-2.9.2
```

Finally, diffing the two results:
```
> diffoscope /nix/store/nh5i5f4w7zchb38wdxiwjvcfnddnzzkm-composer-vendor-2.9.2 /nix/store/x799f3x189r978i557jxvr4kbs1z2v9l-composer-vendor-2.9.2
--- /nix/store/nh5i5f4w7zchb38wdxiwjvcfnddnzzkm-composer-vendor-2.9.2
+++ /nix/store/x799f3x189r978i557jxvr4kbs1z2v9l-composer-vendor-2.9.2
│   --- /nix/store/nh5i5f4w7zchb38wdxiwjvcfnddnzzkm-composer-vendor-2.9.2/vendor
├── +++ /nix/store/x799f3x189r978i557jxvr4kbs1z2v9l-composer-vendor-2.9.2/vendor
│ │   --- /nix/store/nh5i5f4w7zchb38wdxiwjvcfnddnzzkm-composer-vendor-2.9.2/vendor/bin
│ ├── +++ /nix/store/x799f3x189r978i557jxvr4kbs1z2v9l-composer-vendor-2.9.2/vendor/bin
│ │ ├── file list
│ │ │ @@ -1,2 +1,4 @@
│ │ │  jsonlint
│ │ │ -validate-json
│ │ │ +jsonlint.bat
│ │ │ +validate-json
│ │ │ +validate-json.bat
```
