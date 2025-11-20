From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable more functionality on musl
Date: Thu, 20 Nov 2025 08:39:31 +0000
Message-ID: <461277.c3556593423@nixpkgs.nixlore.dev>
In-Reply-To: <461277@nixpkgs.nixlore.dev>
References: <461277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461277#issuecomment-3556593423
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having issues with this. `withUtmp` is enabled on the package, yet the utmp service is not actually included in the output. This results in the system unit generation failing:
```
missing /nix/store/rr7jafa61b16hvv2xpsdsp7aq9c8ccf0-systemd-x86_64-unknown-linux-musl-258.2/example/systemd/system/systemd-update-utmp.service
```

The utmp service is only enabled if the package is built with utmp, which is now the case:
https://github.com/NixOS/nixpkgs/blob/a45d68a81156672cf32d2bdc3baf707257911e54/nixos/modules/system/boot/systemd.nix#L148

Looking at the systemd log, this is documented:
```
meson.build:1694: WARNING: utmp support is requested but it is not supported when building with musl, disabling it
```

This is because we are still using an old musl patch stack:
https://github.com/NixOS/nixpkgs/blob/a45d68a81156672cf32d2bdc3baf707257911e54/pkgs/os-specific/linux/systemd/musl/0007-musl-meson-gracefully-disable-gshadow-idn-nss-and-ut.patch#L54-L67

So while musl systemd builds, it is now not exactly usable for a nixos system.
