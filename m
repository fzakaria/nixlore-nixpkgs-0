From: "catrielmuller" <catrielmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.13.10 -> 0.20.0
Date: Fri, 02 Jan 2026 03:52:38 +0000
Message-ID: <455630.c3704413637@nixpkgs.nixlore.dev>
In-Reply-To: <455630@nixpkgs.nixlore.dev>
References: <455630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455630#issuecomment-3704413637
X-GitHub-Login: catrielmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @prusnak! I hope you’re doing well. I just wanted to point out a potential issue: there's a conflict at this line in the Trezor firmware: https://github.com/trezor/trezor-firmware/blob/main/python/pyproject.toml#L27 .
The click version is currently set to 8.3.1, as noted here: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/click/default.nix#L54 .

I've added an overlay to help resolve the dependency issue, but feel free to make any adjustments directly in the Trezor package. Thanks for your attention to this!
```
pkgs-trezor = import inputs.trezor-patch {
  inherit system;
  config.allowUnfree = true;
  # Insecure Packages
  config.permittedInsecurePackages = [
    "python3.13-ecdsa-0.19.1"
  ];
  overlays = [
    (final: prev: {
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (pyFinal: pyPrev: {
          trezor = pyPrev.trezor.overridePythonAttrs (oldAttrs: {
            postPatch = (oldAttrs.postPatch or "") + ''
              sed -i 's/<8.3//g' pyproject.toml
            '';
          });
        })
      ];
    })
  ];
};
```
