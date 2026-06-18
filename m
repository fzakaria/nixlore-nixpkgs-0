From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ceph: 20.2.1 -> 20.2.2
Date: Thu, 18 Jun 2026 10:21:44 +0000
Message-ID: <532516.rc3435021955@nixpkgs.nixlore.dev>
In-Reply-To: <532516.rc3432366169@nixpkgs.nixlore.dev>
References: <532516@nixpkgs.nixlore.dev> <532516.rc3432366169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532516#discussion_r3435021955
X-GitHub-Login: nh2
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

Yes, and Ceph logs can get large after a while.

I have mixed feelings about `journald`, because it is so extremely slow that searching it is a pain compared to normal files, and so often I found that journals have already been cleared and my logs lost.

I think it would make sense though that users could configure that if they want everything in `journald`. I don't know yet if Ceph makes that easy.

I'll also add a release notes entry for this.
