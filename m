From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdm: use systemd-userdbd
Date: Wed, 13 May 2026 17:34:16 +0000
Message-ID: <519148.rc3236278205@nixpkgs.nixlore.dev>
In-Reply-To: <519148.rc3235995772@nixpkgs.nixlore.dev>
References: <519148@nixpkgs.nixlore.dev> <519148.rc3235995772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519148#discussion_r3236278205
X-GitHub-Login: nekowinston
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

Users need to use `services.pipewire.enable = lib.mkForce false;` to disable pipewire now, and the linked Fedora configuration has also since been removed: https://src.fedoraproject.org/rpms/gdm/c/29b8d24d031de486e8f74a1263d63a2595fd1a8f?branch=f43

If we want to keep supporting this config for the minority of users opting out of pipewire-by-default, we'd have to somehow create those files after their homes are allocated. I don't mind if we somehow keep it working, but I didn't want to have dead code sticking around that wasn't doing anything.

and I'll clean up the commits.
