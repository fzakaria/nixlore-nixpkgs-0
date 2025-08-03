From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sun, 03 Aug 2025 09:21:34 +0000
Message-ID: <430267.c3148287048@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3148287048
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's what the PR body led me to believe, but @flokli seems to think we have to wait for M2.

M1 and M2 use the same defconfig. We don't provide a selection of whether the machine is M1 or M2 to conditionally pick the one in nixpkgs for M1 only.

> i believe multi-os support is [AsahiLinux/u-boot@1d4edd8~3...1d4edd8](https://github.com/AsahiLinux/u-boot/compare/1d4edd8~3...1d4edd8) basically this makes u-boot prefer the esp selected in `/chosen:asahi,efi-system-partition`. This way multiple asahi linux esps can coexist without u-boot getting confused about which one is currently booted. this is probably not how most users are doing it, and we will be making ubootAppleM1 opt in anyway

I'm quite confident there are people who boot both Fedora Asahi Linux and NixOS on their machines. And this code prevents U-Boot to pick up the wrong ESP. Imagine selecting NixOS in the boot picker, yet our U-Boot accidentally loading the Fedora boot entries. It's part of the "ensuring peaceful co-ecistence" part in https://asahilinux.org/docs/platform/open-os-interop/ and we really really shouldn't break this.

> I agree. Why do we have to make M1 users wait for M2 support?

We don't make M1 users wait more than necessary. They can use nixos-apple-silicon to get a U-Boot from the downstream tree (or ship a similar expression like this PR in their overlays), which will work on both M1 and M2, because it can use downstream Asahi sources. And they realistically need nixos-apple-silicon anyways, until the remaining bits (like kernel) is upstreamed.

As written above, I don't think there's a lot of gain in adding this expression now. It'll be worse than what we have in nixos-apple-silicon (because it's lacking features), it'll confuse users thinking it might be something it's not. I don't see it being a net benefit to have in nixpkgs right now.
