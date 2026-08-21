From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux_7_2.ddcci-driver
Date: Fri, 21 Aug 2026 10:10:37 +0000
Message-ID: <554041.c5368496534@nixpkgs.nixlore.dev>
In-Reply-To: <554041@nixpkgs.nixlore.dev>
References: <554041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554041#issuecomment-5368496534
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary solution: 

```nix
  boot.kernelPackages = # Remove when upstream fix is done
    let
      patch = p: p.extend(self: super: {
        ddcci-driver = super.ddcci-driver.overrideAttrs (fin: prev: {
          src = pkgs.fetchFromGitLab {
            # https://gitlab.com/dkadioglu/ddcci-driver-linux/-/tree/replace-strncpy-strscpy
            owner = "dkadioglu";
            repo = "ddcci-driver-linux";
            rev = "db5d6b87b2c85ff91a4470c50a4da99534d9917c";
            hash = "sha256-l8e9J2ZVtH5rJ47toi+A1K0mneQu1W/ik2cQHz7QRwY=";
          };
        });
      });

    in patch pkgs.linuxPackages_latest;
```
