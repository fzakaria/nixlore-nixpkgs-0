From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/restic: prevent start when rebuilding system
Date: Thu, 16 Apr 2026 22:15:46 +0000
Message-ID: <499091.rc3096682240@nixpkgs.nixlore.dev>
In-Reply-To: <499091.rc3086067233@nixpkgs.nixlore.dev>
References: <499091@nixpkgs.nixlore.dev> <499091.rc3086067233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499091#discussion_r3096682240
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

Hi, @hmenke 

Ok sorry my work have take some time.
Have re read your suggestion.
So restartIfChanged = false; is in module and is not for same.
My fix is not for the service but for the timer when is set.
So is ok @SuperSandro2000 you can merge.

Best Regards
