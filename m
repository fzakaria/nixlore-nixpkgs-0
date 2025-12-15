From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.nitrokey (and as a result pynitrokey)
Date: Mon, 15 Dec 2025 04:58:34 +0000
Message-ID: <470699.c3652943668@nixpkgs.nixlore.dev>
In-Reply-To: <470699@nixpkgs.nixlore.dev>
References: <470699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470699#issuecomment-3652943668
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlay to use https://github.com/NixOS/nixpkgs/pull/470692 with:

```nix
(_: _: let
  fix = import (pkgs.fetchFromGitHub {
    owner = "nixos";
    repo = "nixpkgs";
    rev = "d65d092d2f439b00fdbaa9cce5756e16fe62a492";
    hash = "sha256-1ijvaqKId0NqZoePsc8YDTGm7nllk36SD1SJ4tR8ctI=";
  }) {};
in {
  inherit (fix) pynitrokey;
})
```

Works fine on my side, tested basic functionality with several NK3.
