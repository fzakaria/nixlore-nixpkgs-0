From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-rs: 0.3.1 -> 0.3.2
Date: Mon, 26 Oct 2026 08:08:48 +0000
Message-ID: <578782.c6411232750@nixpkgs.nixlore.dev>
In-Reply-To: <578782@nixpkgs.nixlore.dev>
References: <578782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578782#issuecomment-6411232750
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mserajnik 

I am running nixos 26.05 with those patches here to verify:

```nix
  # https://github.com/NixOS/nixpkgs/pull/578782
  # Second fan detection on InfinityBook Pro AMD. Uses the package expression from the PR head.
  nixpkgs.overlays = [
    (final: _prev: {
      tuxedo-rs = final.callPackage (final.fetchurl {
        url = "https://raw.githubusercontent.com/NixOS/nixpkgs/fcf0b1fb075276f7384a2abead5fb78a12781f30/pkgs/by-name/tu/tuxedo-rs/package.nix";
        hash = "sha256-UNbLZ8R8Z8uiMmQRwJe2XqP/EqcOUFGzZ17uAqF+5jg=";
      }) { };
    })
  ];

  # https://github.com/NixOS/nixpkgs/pull/577948#issuecomment-6401766211
  boot.kernelPackages = pkgs.linuxPackages_latest.extend (
        kernelFinal: kernelPrev: {
          tuxedo-drivers = kernelPrev.tuxedo-drivers.overrideAttrs (_old: {
            version = "4.25.0";

            src = pkgs.fetchFromGitLab {
              group = "tuxedocomputers";
              owner = "development/packages";
              repo = "tuxedo-drivers";
              rev = "v4.25.0";
              hash = "sha256-AER+JPl3lem1OFV51VdOZAnr3Uy1BFSpEJNrE+shYis=";
            };

            postInstall = ''
            substituteInPlace files/usr/lib/udev/rules.d/* \
              --replace-quiet "/bin/bash" "${pkgs.lib.getExe pkgs.bash}" \
              --replace-quiet "/bin/sh" "${pkgs.lib.getExe pkgs.bash}"

            install -Dm0644 \
              -t "$out/etc/udev/rules.d" \
              files/usr/lib/udev/rules.d/*
          '';
          });
        }
      );
```

I can verify on TUXEDO InfinityBook Pro AMD Gen10:
 - i can switch to overboost mode using tailor-rs ui tool
 - i can run stress-ng -c 24 produces 65W power reading in btop --> both fans are running and temps are ~80° Celsius
 - i run on kernel 7.3.0
 
 My takeway: everything works as expected.
