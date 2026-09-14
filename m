From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 04:55:52 +0000
Message-ID: <540675.rc4002309117@nixpkgs.nixlore.dev>
In-Reply-To: <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev> <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#discussion_r4002309117
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -113,6 +162,102 @@ in
> [...]
> +                "sleep.target"
> +              ];
> +              before = [
> +                "shutdown.target"
> +                "sleep.target"
> +              ];
> +              # avoid contending with scrub for I/O if both are enabled
> +              after = [ "btrfs-scrub-${fs'}.service" ];

I think this might not work as intended, since the [`After=`](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Before=) only waits until the referenced service has been started.
As far as I know the scrub service is considered started immediately after the scrub command started execution, resulting in the balance not being delayed.
