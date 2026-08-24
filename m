From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: add automatic backup support
Date: Mon, 24 Aug 2026 16:13:06 +0000
Message-ID: <553311.rc3845301822@nixpkgs.nixlore.dev>
In-Reply-To: <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
References: <553311@nixpkgs.nixlore.dev> <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553311#discussion_r3845301822
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kvrocks-backup.nix b/nixos/tests/kvrocks-backup.nix
> @@ -0,0 +1,87 @@
> [...]
> +    services.kvrocks = {
> +      enable = true;
> +      settings.log-level = "debug";
> +      backup.enable = true;
> +    };
> +
> +    specialisation."nonDefaultBackupDir".configuration = {
> +      services.kvrocks.settings.backup-dir = "/var/lib/kvrocks-backups/checkpoint";

Let's use a non-`/var/lib` target to ensure that it both gets created and the sandboxing lets it through without being part of any special case.

```suggestion
      services.kvrocks.settings.backup-dir = "/srv/kvrocks-backups/checkpoint";
```
