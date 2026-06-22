From: "wladerer" <wladerer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Symlinked elements.ini to prevent crash when VESTA binary is called
Date: Mon, 22 Jun 2026 11:30:38 +0000
Message-ID: <534201.c4767792394@nixpkgs.nixlore.dev>
In-Reply-To: <534201@nixpkgs.nixlore.dev>
References: <534201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534201#issuecomment-4767792394
X-GitHub-Login: wladerer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have home-manager? I would place it there and try.
```bash
# home.nix
  { pkgs, ... }: {
    home.packages = [ pkgs.vesta-viewer ];
  }

  home-manager switch
  VESTA any.cif
```
Otherwise, you could create dummy symlinks to mimic how you have two buildEnvs from `environment.systemPackages` and `home.packages`
```bash 
out=$(nix-build '<nixpkgs>' -A vesta-viewer --no-out-link)
  rm -rf /tmp/l1 /tmp/l2 && mkdir -p /tmp/l1/bin /tmp/l2/bin
  for b in VESTA VESTA-core VESTA-gui; do ln -s "$out/bin/$b" /tmp/l1/bin/$b; done
  for b in VESTA VESTA-core VESTA-gui; do ln -s "/tmp/l1/bin/$b" /tmp/l2/bin/$b; done
  /tmp/l1/bin/VESTA any.cif  
  /tmp/l2/bin/VESTA any.cif # doesnt work
```
