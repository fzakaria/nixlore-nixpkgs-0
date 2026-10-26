From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-laptop-kmod: install module certificate during module installation
Date: Mon, 26 Oct 2026 19:51:10 +0000
Message-ID: <579326.c6425812327@nixpkgs.nixlore.dev>
In-Reply-To: <579326@nixpkgs.nixlore.dev>
References: <579326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579326#issuecomment-6425812327
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi! this is already fixed on latest master. it was fixed by #575818, with the switch to the generic `modules_install` machinery which handles this correctly.

```console
$ nix-build -A linuxPackages_latest.framework-laptop-kmod.all
/nix/store/nmpzbm30rc9h5bznwbw00d23gs9scwk0-framework-laptop-kmod-0-unstable-2024-09-15
$ tree /nix/store/nmpzbm30rc9h5bznwbw00d23gs9scwk0-framework-laptop-kmod-0-unstable-2024-09-15
/nix/store/nmpzbm30rc9h5bznwbw00d23gs9scwk0-framework-laptop-kmod-0-unstable-2024-09-15
└── lib
    └── modules
        └── 7.3.0
            └── extra
                ├── framework_laptop.ko.cer
                └── framework_laptop.ko.xz
````
