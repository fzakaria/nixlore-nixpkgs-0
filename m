From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liquidtux depends on python
Date: Tue, 24 Feb 2026 22:26:35 +0000
Message-ID: <469634.c3955090336@nixpkgs.nixlore.dev>
In-Reply-To: <469634@nixpkgs.nixlore.dev>
References: <469634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469634#issuecomment-3955090336
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone finding this
```nix
boot.kernelPackages = pkgs.linuxPackages.extend (
    self: super: {
      kernel = super.kernel.override {
        moduleBuildDependencies = super.kernel.moduleBuildDependencies or [] ++ [pkgs.python3Minimal];
      };
    }
  );
```
I think it needs to be changed upstream for all kernels that now do have this dependency for all modules.

At this point I can't really believe that I'm the first and only one finding this, so I guess it will get attention soon.


**Edit:** I thought I tested that. Don't know what went wrong. But in the end I had to override the liquidtux package directly. Less elegant but works.
```nix
  boot.kernelPackages = pkgs.linuxPackages.extend (
    self: super: {
      liquidtux = super.liquidtux.overrideAttrs (oldAttrs: {
        nativeBuildInputs = (oldAttrs.nativeBuildInputs or []) ++ [pkgs.python3Minimal];
      });
    }
  );
```
