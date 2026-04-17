From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/restic: prevent start when rebuilding system
Date: Fri, 17 Apr 2026 06:55:22 +0000
Message-ID: <499091.rc3098416656@nixpkgs.nixlore.dev>
In-Reply-To: <499091.rc3086067233@nixpkgs.nixlore.dev>
References: <499091@nixpkgs.nixlore.dev> <499091.rc3086067233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499091#discussion_r3098416656
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -505,6 +505,7 @@ in
>        lib.nameValuePair "restic-backups-${name}" {
>          wantedBy = [ "timers.target" ];
>          inherit (backup) timerConfig;
> +        unitConfig.X-OnlyManualStart = true;

Thanks for following up on that.
