From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: splices do not compose correctly
Date: Sun, 08 Mar 2026 06:29:38 +0000
Message-ID: <476822.c4018478688@nixpkgs.nixlore.dev>
In-Reply-To: <476822@nixpkgs.nixlore.dev>
References: <476822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476822#issuecomment-4018478688
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa can you provide a more specific repro? i'm trying this from x86_64-linux on nixpkgs c7827bb7e7f9169f0b0099555241bc004f8c5944 and not seeing any issue:
```
$ nix-build -A pkgsCross.aarch64-multiplatform.linux --dry-run
these 2 derivations will be built:
  /nix/store/h7crmphhidrrq99249lwhq8yrhcb2pdv-linux-config-aarch64-unknown-linux-gnu-6.18.16.drv
  /nix/store/nyqkp1jx80092hymwilr5zlfigjv2qfw-linux-aarch64-unknown-linux-gnu-6.18.16.drv
$ nix-build -A pkgsCross.aarch64-multiplatform.linux_testing --dry-run
these 2 derivations will be built:
  /nix/store/xnghlaidkzdywg9w659piig4yf5smbal-linux-config-aarch64-unknown-linux-gnu-6.19.6.drv
  /nix/store/31g8fq9zfwm2vvjarsriiakg3iyj8ni7-linux-aarch64-unknown-linux-gnu-6.19.6.drv
```

further, [this comment](https://github.com/NixOS/nixpkgs/issues/476822#issuecomment-3961311461) still repros for me: `python3Packages.bcrypt` and every `pkgsCross.*.buildPackages.python3Packages.bcrypt` i tried eval equivalently.
