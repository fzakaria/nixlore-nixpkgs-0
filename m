From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/boot/loader/generic-extlinux-compatible: useGenerationDeviceTree should not affect all generations
Date: Sat, 29 Aug 2026 12:02:47 +0000
Message-ID: <556832.c5462307415@nixpkgs.nixlore.dev>
In-Reply-To: <556832@nixpkgs.nixlore.dev>
References: <556832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556832#issuecomment-5462307415
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option got introduced in https://github.com/NixOS/nixpkgs/pull/125451. Though it's not this option that's the culprit, the option description is a bit misleading.  `dtCfg.name` gets passed to the builder, and it uses this to rewrite /all/ entries, rather than parsing from existing entries.

The builder shell script is quite primitive. The proper way forward would probably to switch the extlinux builder to use bootspec, which would allow to persist these options per generation. Though it's also a lot of work, which is probably why noone did it so far ;-)
