From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 04:34:14 +0000
Message-ID: <540675.rc4002231302@nixpkgs.nixlore.dev>
In-Reply-To: <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev> <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#discussion_r4002231302
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -113,6 +162,102 @@ in
> [...]
> +              serviceConfig = {
> +                # simple and not oneshot, otherwise ExecStop is not used
> +                Type = "simple";
> +                Nice = 19;
> +                IOSchedulingClass = "idle";
> +                ExecStart = "${pkgs.btrfs-progs}/bin/btrfs balance start
> +                  -musage=${toString cfgBalance.musage}
> +                  -dusage=${toString cfgBalance.dusage} ${fs}";

`fs` should be escaped (with `utils.escapeSystemdExecArg`), since it may contain spaces or other special characters.
To be safe I would prefer the whole command line (except for specifiers like %f if templates are used) to be escaped (`utils.escapeSystemdExecArgs`).

The same is true for `ExecStop`.
