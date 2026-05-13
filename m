From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdm: use systemd-userdbd
Date: Wed, 13 May 2026 16:45:24 +0000
Message-ID: <519148.rc3235995772@nixpkgs.nixlore.dev>
In-Reply-To: <519148.patch.d0e9d50fb3e7@nixpkgs.nixlore.dev>
References: <519148@nixpkgs.nixlore.dev> <519148.patch.d0e9d50fb3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519148#discussion_r3235995772
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -25,22 +25,6 @@ let
> [...]
> -    load-module module-native-protocol-unix
> -    load-module module-default-device-restore
> -    load-module module-always-sink
> -    load-module module-intended-roles
> -    load-module module-suspend-on-idle
> -    load-module module-position-event-sounds
> -  '';
> -

Why do this and the corresponding tmpfiles settings get removed in “nixos/gdm: use systemd-userdbd to allocate `gdm-greeter` users”? Is PulseAudio no longer being used? That would make sense, but is that tied to systemd-userdb? More explanation in the commit message, or splitting out into a separate commit (or even PR?) if it’s independent, would be great.
