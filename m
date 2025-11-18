From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlton related changes
Date: Tue, 18 Nov 2025 20:00:42 +0000
Message-ID: <462095.c3549358241@nixpkgs.nixlore.dev>
In-Reply-To: <462095@nixpkgs.nixlore.dev>
References: <462095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462095#issuecomment-3549358241
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this PR also gives us `lunarml` and `smlpkg` support on `aarch64-linux` for free, since both depend on mlton's platforms ([lunarml](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/lu/lunarml/package.nix#L60), [smlpkg](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sm/smlpkg/package.nix#L46))
> 
> both built on `aarch64-linux` and seem to be working

same with: 
- `smlfmt` - https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sm/smlfmt/package.nix#L40
- `smlfut` - https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/sm/smlfut/package.nix#L42
- `initool` - https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/in/initool/package.nix#L33

`smlfmt` and `initool` built on `aarch64-linux` and basic functionality of the binaries has been tested
`smlfut` doesn't build due to its dependency on `mlkit` in `nativeCheckInputs` which hasn't been ported to `aarch64-linux` yet
it builds with `nix-build --impure --expr 'with import ./. { }; smlfut.overrideAttrs (_: { doCheck = false; })'` and seems to work
