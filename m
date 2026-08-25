From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: add automatic backup support
Date: Tue, 25 Aug 2026 02:55:55 +0000
Message-ID: <553311.rc3849203205@nixpkgs.nixlore.dev>
In-Reply-To: <553311.rc3845287859@nixpkgs.nixlore.dev>
References: <553311@nixpkgs.nixlore.dev> <553311.rc3845287859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553311#discussion_r3849203205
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

Kvrocks needs write permission of the **parent dir** of backup dir. I'm worried that auto config might unexpectedly modify the dir's owner and group.
