From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Tue, 09 Jun 2026 08:48:03 +0000
Message-ID: <528642.c4658033594@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4658033594
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the right way to enable `gcc.arch`? I got them from https://wiki.nixos.org/wiki/Build_flags
```nix
let
  gcc = rec {
    arch = "skylake";
    tune = arch;
  };
  nixpkgs = import ./default.nix {
    localSystem = {
      system = "x86_64-linux";
    };
    hostPlatform = { inherit gcc; };
  }
in
nixpkgs;
```
