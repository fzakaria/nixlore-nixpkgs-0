From: "xvrdm" <xvrdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.7.34 -> 1.8.26
Date: Tue, 18 Nov 2025 11:35:11 +0000
Message-ID: <460030.c3547148723@nixpkgs.nixlore.dev>
In-Reply-To: <460030@nixpkgs.nixlore.dev>
References: <460030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460030#issuecomment-3547148723
X-GitHub-Login: xvrdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_!!! Please ignore issue described and see resolution below. Leaving the text as it still provides a working `extraPythonPackages` example for future readers !!!_

@kilianar I wasn't aware of this mechanism thank you. I guess there are advantages to keep it minimal by default.

I tried the `flake.nix` below, and it indeed changed the error message on `quarto render`. I am not sure why it doesn't work, but at least it doesn't seem link to the absence of papermill anymore.

```
{
  description = "A basic quarto python example";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-25.05";
    nixpkgskilianar.url = "github:kilianar/nixpkgs?ref=quarto-1.8.25";
  };

  outputs = { self, nixpkgs, nixpkgskilianar }:
  let
    pkgs = nixpkgs.legacyPackages."aarch64-linux";
    pkgskilianar = nixpkgskilianar.legacyPackages."aarch64-linux";
    # Wrap Quarto with additional Python packages
    quartoWithPython = pkgskilianar.quarto.override {
      extraPythonPackages = ps: with ps; [
        ipykernel
        papermill
      ];
    };
  in
  {
    devShells."aarch64-linux".default = pkgs.mkShell {
      packages = [
        (pkgs.python313.withPackages(pypkgs: with pypkgs; [
          pandas
         ]))
        
        quartoWithPython
      ];
    };
  };
}
```

```
ERROR:

'str' object has no attribute 'items'
WARN: Error encountered when rendering files
```
