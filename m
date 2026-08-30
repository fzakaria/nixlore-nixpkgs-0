From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: add automatic backup support
Date: Sun, 30 Aug 2026 15:49:12 +0000
Message-ID: <553311.rc3889812596@nixpkgs.nixlore.dev>
In-Reply-To: <553311.rc3845287859@nixpkgs.nixlore.dev>
References: <553311@nixpkgs.nixlore.dev> <553311.rc3845287859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553311#discussion_r3889812596
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kvrocks-backup.nix b/nixos/tests/kvrocks-backup.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    specialisation."nonDefaultBackupDir".configuration = {
> +      services.kvrocks.settings.backup-dir = "/var/lib/kvrocks-backups/checkpoint";
> +      systemd.tmpfiles.settings."10-kvrocks-backup-custom"."/var/lib/kvrocks-backups".d = {
> +        user = "kvrocks";
> +        group = "kvrocks";
> +        mode = "0700";
> +      };

I think there’s a cleaner way: when `services.kvrocks.backup` is enabled, set `backup-dir` to `${backup.location}/checkpoint`.

That lets the module safely manage `location` with tmpfiles, satisfies Kvrocks’ requirement that the parent of `backup-dir` is writable, and also avoids an extra `cp -a` after BGSAVE succeeds.
