From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.13.10 -> 0.20.0
Date: Tue, 28 Oct 2025 13:45:45 +0000
Message-ID: <455630.rc2469642178@nixpkgs.nixlore.dev>
In-Reply-To: <455630.patch.05ae75ce8df7@nixpkgs.nixlore.dev>
References: <455630@nixpkgs.nixlore.dev> <455630.patch.05ae75ce8df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455630#discussion_r2469642178
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
> @@ -39,12 +46,29 @@ buildPythonPackage rec {
> [...]
> +
> +  optional-dependencies.ble = [ bleak ];
> +  optional-dependencies.extra = [ pillow ];
> +  optional-dependencies.hidapi = [ hidapi ];
> +  optional-dependencies.ethereum = [ web3 ];
> +  optional-dependencies.qt-widgets = [ pyqt5 ];
> +  # optional-dependencies.stellar = [ stellar-sdk ]; # missing in nixpkgs
> +  optional-dependencies.full = [

```suggestion
  optional-dependencies.full = lib.flatten (lib.attrValies (lib.removeAttrs optional-dependencies [ "full" ]));
```
