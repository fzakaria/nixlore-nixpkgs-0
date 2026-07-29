From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped: wrong GTK theme/font used after updating from 74cc63f to 8f0500b
Date: Wed, 29 Jul 2026 12:14:28 +0000
Message-ID: <540847.c5117589412@nixpkgs.nixlore.dev>
In-Reply-To: <540847@nixpkgs.nixlore.dev>
References: <540847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540847#issuecomment-5117589412
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay rebuilt firefox on b471514bed69 with this (the fontconfig bump, with onnxruntime tests disabled cause for some reason were breaking):
```nix
let
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/b471514bed69eff5255c8e63c1f80e5fe56c616f.tar.gz";
    sha256 = "pMp70Dx62xa8XFOLvrcCLSyw22HCEoYyYd5W+bUfqsc=";
  };
  pkgs = import nixpkgs {
    overlays = [(
      final: prev: {
        fontconfig = prev.fontconfig.overrideAttrs (finalAttrs: prevAttrs: {
          version = "2.18.2";
          src = final.fetchurl {
            url = "https://gitlab.freedesktop.org/api/v4/projects/890/packages/generic/fontconfig/${finalAttrs.version}/fontconfig-${finalAttrs.version}.tar.xz";
            hash = "sha256-z45ldu8EhMFQeb2vd82cUcRk31NlgUraTT7nMx6jHrU=";
          };
        });
        onnxruntime = prev.onnxruntime.overrideAttrs {
          doCheck = false;
          doInstallCheck = false;
        };
      }
    )];
  };
in
pkgs.firefox
```
...and after two days it finally finished: it works again 🎉
