From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: failure to copy the boot kernel image in the boot partition is not detected
Date: Wed, 18 Mar 2026 15:00:00 +0000
Message-ID: <500035.c4083228686@nixpkgs.nixlore.dev>
In-Reply-To: <500035@nixpkgs.nixlore.dev>
References: <500035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500035#issuecomment-4083228686
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really wouldn't be something that should be handled at the level of switch-to-configuration either, since that program just [executes the bootloader install program](https://github.com/jmbaur/nixpkgs/blob/c5c621704b6e44c1b078914a2b19910867d4e361/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs#L187). It should be up to each bootloader install program to perform this kind of checking. Which bootloader are you using? I think this issue should be re-pointed to that instead of nixos-rebuild or switch-to-configuration.
