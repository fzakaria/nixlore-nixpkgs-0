From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: add automatic backup support
Date: Fri, 28 Aug 2026 11:00:53 +0000
Message-ID: <553311.rc3880053375@nixpkgs.nixlore.dev>
In-Reply-To: <553311.rc3845287859@nixpkgs.nixlore.dev>
References: <553311@nixpkgs.nixlore.dev> <553311.rc3845287859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553311#discussion_r3880053375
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

That's an unexpected requirement 😅 

Do you think a reasonable way to solve it would be to have the user configure `backup-dir` and then silently (but documented in the module option) append `/checkpoint` to the path they set? That would let us add the directory to tmpfiles without problems, right?
