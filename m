From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 04:43:04 +0000
Message-ID: <540675.rc4002262590@nixpkgs.nixlore.dev>
In-Reply-To: <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev> <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#discussion_r4002262590
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -113,6 +162,102 @@ in
> [...]
> +                Nice = 19;
> +                IOSchedulingClass = "idle";
> +                ExecStart = "${pkgs.btrfs-progs}/bin/btrfs balance start
> +                  -musage=${toString cfgBalance.musage}
> +                  -dusage=${toString cfgBalance.dusage} ${fs}";
> +                # if the service is stopped before balance end, cancel it
> +                ExecStop = pkgs.writeShellScript "btrfs-balance-maybe-cancel" ''
> +                  (${pkgs.btrfs-progs}/bin/btrfs balance status ${fs} | ${pkgs.gnugrep}/bin/grep "No balance found") || ${pkgs.btrfs-progs}/bin/btrfs balance cancel ${fs}

This can still fail if the balance operation completes between the call to `btrfs balance status` and `btrfs balance cancel`.
This was solved on [master](https://github.com/NixOS/nixpkgs/blob/f9df55dbbacef10363b731663f2061df5c01a969/nixos/modules/tasks/filesystems/btrfs.nix#L174) by using a Python script, which can also be used in this case, since [`btrfs balance cancel`](https://man7.org/linux/man-pages/man8/btrfs-balance.8.html#EXIT_STATUS) will exit with 2 if no balance is running.
