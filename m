From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sun, 03 Aug 2025 08:15:00 +0000
Message-ID: <430267.c3148200160@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3148200160
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i believe multi-os support is https://github.com/AsahiLinux/u-boot/compare/1d4edd8~3...1d4edd8 basically this makes u-boot prefer the esp selected in `/chosen:asahi,efi-system-partition`. This way multiple asahi linux esps can coexist without u-boot getting confused about which one is currently booted. this is probably not how most users are doing it, and we will be making ubootAppleM1 opt in anyway

the downstream patches on the current `asahi` branch (which is https://github.com/AsahiLinux/u-boot/commit/b7abd70a31aba7eb6773c9114199772bcafb19e4 now) are, to summarize:

- multi os (as mentioned)
- dts for m1 and m2 devices: we don't need those in uboot, we can build them from linux
- m2 built-in keyboard
- usb keyboard

so, upstream should work for m1 fine
