From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ceph: 20.2.1 -> 20.2.2
Date: Thu, 18 Jun 2026 01:01:59 +0000
Message-ID: <532516.rc3432366169@nixpkgs.nixlore.dev>
In-Reply-To: <532516.patch.2797ddb1f3c2@nixpkgs.nixlore.dev>
References: <532516@nixpkgs.nixlore.dev> <532516.patch.2797ddb1f3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532516#discussion_r3432366169
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -481,6 +481,15 @@ in
> [...]
> +        # (`log_to_file = true`, `log_file = /var/log/ceph/$cluster-$name.log`).
> +        # The daemons run as the unprivileged `ceph` user under
> +        # `ProtectSystem=full` and cannot create this directory themselves, and
> +        # Ceph silently discards its logs if the directory is missing; it does
> +        # not even warn; the `::open()` failure in `Log::reopen_log_file()` is
> +        # ignored, see https://github.com/ceph/ceph/blob/v20.2.1/src/log/Log.cc#L165-L174.
> +        # Create the directory so logging works out of the box.
> +        "/var/log/ceph".d = defaultConfig;

I always get a weird feeling whenever something might be logging without logrotate or friends being around.
Not a blocker by all means.
However, if we have a way of making everything log to *journald* in some way we should probably do that.
