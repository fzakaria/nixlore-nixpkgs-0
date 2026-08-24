From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: add automatic backup support
Date: Mon, 24 Aug 2026 16:11:09 +0000
Message-ID: <553311.rc3845287859@nixpkgs.nixlore.dev>
In-Reply-To: <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
References: <553311@nixpkgs.nixlore.dev> <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553311#discussion_r3845287859
X-GitHub-Login: h7x4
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

This shouldn't really be needed for this test to work, right? The module can define these tmpfile rules automatically. Maybe it would be good to remove this config to assert that it works without any extra effort from the user?
