From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Thu, 09 Oct 2025 16:03:21 +0000
Message-ID: <448026.rc2417255058@nixpkgs.nixlore.dev>
In-Reply-To: <448026.patch.0c1b30c8aaee@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.patch.0c1b30c8aaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2417255058
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-webring/package.nix b/pkgs/by-name/go/go-webring/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchgit {
> +    url = "https://git.sr.ht/~amolith/go-webring";
> +    rev = "0b5b1bf21ff91119ea2dd042ee9fe94e9d1cd8d4";
> +    hash = "sha256-az6vBOGiZmzfsMjYUacXMHhDeRDmVI/arCKCpHeTcns=";
> +  };
> +
> +  vendorHash = "sha256-3PnXB8AfZtgmYEPJuh0fwvG38dtngoS/lxyx3H+rvFs=";
> +

```suggestion
  lib,
  nixosTests,
}:
buildGoModule {
  pname = "go-webring";
  version = "2024-12-18";

  src = fetchgit {
    url = "https://git.sr.ht/~amolith/go-webring";
    rev = "0b5b1bf21ff91119ea2dd042ee9fe94e9d1cd8d4";
    hash = "sha256-az6vBOGiZmzfsMjYUacXMHhDeRDmVI/arCKCpHeTcns=";
  };

  vendorHash = "sha256-3PnXB8AfZtgmYEPJuh0fwvG38dtngoS/lxyx3H+rvFs=";

  passthru.tests.nixos = nixosTests.go-webring;

```
