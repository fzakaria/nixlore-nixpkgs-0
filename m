From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] lomiri-qt6: init
Date: Fri, 10 Jul 2026 06:21:06 +0000
Message-ID: <467662.rc3556792885@nixpkgs.nixlore.dev>
In-Reply-To: <467662.patch.5c1a7e1ad207@nixpkgs.nixlore.dev>
References: <467662@nixpkgs.nixlore.dev> <467662.patch.5c1a7e1ad207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467662#discussion_r3556792885
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1066,6 +1066,8 @@ mapAliases {
>    libpthreadstubs = libpthread-stubs; # Added 2025-02-04
>    libpulseaudio-vanilla = throw "'libpulseaudio-vanilla' has been renamed to/replaced by 'libpulseaudio'"; # Converted to throw 2025-10-27
>    libqt5pas = throw "'libqt5pas' has been renamed to/replaced by 'libsForQt5.libqtpas'"; # Converted to throw 2025-10-27
> +  libqtdbusmock = warnAlias "'libqtdbusmock' has been renamed to 'libsForQt5.libqtdbusmock'"; # Added 2026-03-10
> +  libqtdbustest = warnAlias "'libqtdbustest' has been renamed to 'libsForQt5.libqtdbustest'"; # Added 2026-03-10

Both these `warnAlias`es are problematic. `pkgs.libqtdbusmock` is now a function (a curried `warnAlias`) instead of a package. Seems you forgot to put the package it is an alias to?

```
$ nix build nixpkgs#libqtdbusmock
error: expected flake output attribute 'legacyPackages.x86_64-linux.libqtdbusmock' to be a derivation or path but found a function: «lambda warnAlias @ /nix/store/5g7ixcy11h8qn0l0wp6aas2j6qajybmm-source/pkgs/top-level/aliases.nix:222:10»
```
