From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix build against CUDA 13.3+
Date: Thu, 08 Oct 2026 22:45:03 +0000
Message-ID: <568676.c6070546446@nixpkgs.nixlore.dev>
In-Reply-To: <568676@nixpkgs.nixlore.dev>
References: <568676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568676#issuecomment-6070546446
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm attempting this build now:

```sh
nix build -L --impure --expr '
let
  pkgs = import (builtins.getFlake "github:NixOS/nixpkgs/cb4ab4c3fbddbbb141b18ba4aa89d3526fc3bb78") {
    system = "x86_64-linux";
    config = {
      allowUnfree = true;
      cudaSupport = true;
      cudaCapabilities = [ "8.6" ];
      cudaForwardCompat = false;
    };
    overlays = [
      (final: prev: {
        cudaPackages = prev.cudaPackages_13_4;
      })
    ];
  };
in
  pkgs.opencv4.override { enableCuda = true; }
'
```

The previous failure was at a7868a727837f3c09cee2ce0ca671c76b1589fed which might be out of date, so retrying with cb4ab4c3fbddbbb141b18ba4aa89d3526fc3bb78 now.
