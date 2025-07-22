From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: add buildTestBinaries option, add tests
Date: Tue, 22 Jul 2025 05:48:10 +0000
Message-ID: <427334.rc2221283845@nixpkgs.nixlore.dev>
In-Reply-To: <427334.patch.21c8967f1c05@nixpkgs.nixlore.dev>
References: <427334@nixpkgs.nixlore.dev> <427334.patch.21c8967f1c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427334#discussion_r2221283845
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -338,8 +344,18 @@ lib.extendMkDerivation {
> [...]
>                for pkg in $(getGoDirs ""); do
> -                echo "Building subPackage $pkg"
> -                buildGoDir install "$pkg"
> +                ${
> +                  if buildTestBinaries then
> +                    ''
> +                      echo "Building test binary for $pkg"
> +                      buildGoDir "test -c -o $GOPATH/bin/" "$pkg"

It would have been nice to add this to `GOFLAGS` in the derivation, but as there is no variable substitution for `GOFLAGS`, `$GOPATH` would be used literally.
