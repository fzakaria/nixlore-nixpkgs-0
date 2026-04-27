From: "ebillur" <ebillur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bintools-wrapper
Date: Mon, 27 Apr 2026 17:07:48 +0000
Message-ID: <506295.c4328951511@nixpkgs.nixlore.dev>
In-Reply-To: <506295@nixpkgs.nixlore.dev>
References: <506295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506295#issuecomment-4328951511
X-GitHub-Login: ebillur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It solves the issue on my derivation. I previously solved the issue by implementing 
```
    hostPkgs = import nixpkgs {
      system = "x86_64-linux";
      overlays = overlays;
      config.allowUnsupportedSystem = true;
    };
``` 
and 
```
        pkgsCross =
          pkgs.pkgsCross
          // {
            armv6l-unknown-linux-musleabihf =
              pkgs.pkgsCross.armv6l-unknown-linux-musleabihf
              // {
                tinyxxd = hostPkgs.xxd;
```
which was not a nice solution but it worked. 

This https://github.com/NixOS/nixpkgs/pull/501313 solves my issue on my derivation. I'm just recreating a memory optimized nixos for my old rpi 1b devices. 
 
Thanks @winterqt and @yorickvP.
