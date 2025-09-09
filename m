From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.tuxedo-drivers: 4.14.0 -> 4.15.4
Date: Tue, 09 Sep 2025 04:54:13 +0000
Message-ID: <441147.c3268865283@nixpkgs.nixlore.dev>
In-Reply-To: <441147@nixpkgs.nixlore.dev>
References: <441147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441147#issuecomment-3268865283
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this patch should work: [no-cp-etc-usr.patch](https://github.com/user-attachments/files/22226157/no-cp-etc-usr.patch) You can add that to the build with `patches = [ ... ]`
Strictly speaking that's not about the update but rather an improvement to the package, but we might also want to install the udev rules to `$out`, something like
```sh
install -Dm 0644 -t $out/etc/udev/rules.d usr/lib/udev/rules.d/*
```
in the `postInstall` hook should work. Then people can use that with the `services.udev.packages` or  `boot.initrd.services.udev.packages` nixos options.
