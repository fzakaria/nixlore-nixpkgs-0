From: "dankmolot" <dankmolot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-wg : impossible to rebuild system with linux 6.19
Date: Mon, 06 Apr 2026 05:41:29 +0000
Message-ID: <507018.c4190537750@nixpkgs.nixlore.dev>
In-Reply-To: <507018@nixpkgs.nixlore.dev>
References: <507018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507018#issuecomment-4190537750
X-GitHub-Login: dankmolot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be fixed via using latest release of amneziawg-linux-kernel-module:
```nix
let
  # fix https://github.com/NixOS/nixpkgs/issues/507018
  amneziawg = self: super: {
    # Replace `linuxPackages_zen` wtih your `boot.kernelPackages` option
    linuxPackages_zen = super.linuxPackages_zen.extend (kself: ksuper: {
        amneziawg = ksuper.amneziawg.overrideAttrs (finalAttrs: old: {
            version = "1.0.20260329";
            src = pkgs.fetchFromGitHub {
              owner = "amnezia-vpn";
              repo = "amneziawg-linux-kernel-module";
              tag = "v${finalAttrs.version}";
              hash = "sha256-csKb8xFnsOYnIbnoqbpIY/R7X8OqF9O9pKC/JZH42pA=";
            };
          }
        );
      }
    );
  };
in {
  nixpkgs.overlays = [amneziawg];
}
```
