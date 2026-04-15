From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/restic: prevent start when rebuilding system
Date: Wed, 15 Apr 2026 15:58:22 +0000
Message-ID: <499091.rc3087757840@nixpkgs.nixlore.dev>
In-Reply-To: <499091.rc3086067233@nixpkgs.nixlore.dev>
References: <499091@nixpkgs.nixlore.dev> <499091.rc3086067233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499091#discussion_r3087757840
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -505,6 +505,7 @@ in
>        lib.nameValuePair "restic-backups-${name}" {
>          wantedBy = [ "timers.target" ];
>          inherit (backup) timerConfig;
> +        unitConfig.X-OnlyManualStart = true;

> This should have probably been
> 
> ```nix
> systemd.services."restic-backups-${name}".restartIfChanged = false;
> ```

Hi,

I'll reread it, but I think I've already tested it and it fails.

PS : @SuperSandro2000 I'm finishing my work and I'll check this if you can wait before merging it.

Best Regards
