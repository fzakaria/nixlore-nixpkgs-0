From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pelican-panel: add postgresql support
Date: Fri, 13 Nov 2026 14:51:26 +0000
Message-ID: <587585.rc4564757847@nixpkgs.nixlore.dev>
In-Reply-To: <587585.rc4564548498@nixpkgs.nixlore.dev>
References: <587585@nixpkgs.nixlore.dev> <587585.rc4564548498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587585#discussion_r4564757847
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -253,80 +283,84 @@ in
> [...]
> -        wantedBy = [ "timers.target" ];
> -        timerConfig = {
> -          OnCalendar = "*-*-* *:*:12";
> -          Persistent = true;
> +        timers.pelican-scheduler = {
> +          wantedBy = [ "timers.target" ];
> +          timerConfig = {
> +            OnCalendar = "*-*-* *:*:12";

It's just an observation, not marked for change. I'll be going through the module at some point to see what can be changed.
