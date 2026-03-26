From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Thu, 26 Mar 2026 22:48:56 +0000
Message-ID: <492341.rc2998087483@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2996398592@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2996398592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2998087483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -54,6 +55,15 @@ in
>        '';
>      };
>  
> +    openFirewall = lib.mkOption {

> Users can use `sendspin` without issue over a websocket, like the frontend does. But the port for the frontend is not actually opened, likely arguing that most would use a reverse-proxy like nginx for that.

That is sadly because there is no option to change the port from the CLI. I am actually using a nginx before music assistant and I needed to start it up once, change it under admin settings and then I could get it working. I don't like it either and the default port shadowed another service. 😅 
If someone has a good idea how to improve that, please let me know 🙈 

> And the current implementation is missing other providers like `snapcast`.

Going to open another PR after this one to add that https://www.music-assistant.io/player-support/snapcast/#:~:text=Clients%20are%20created%20by%20pointing%20a%20browser%20or%20Snapdroid%20at%20%3CYOUR%5FMA%5FIP%5FADDRESS%3E%3A1780%2E%20The%20browser%20tab%20must%20remain%20open%20to%20maintain%20the%20stream

> On the other hand services.avahi.enable = lib.elem "airplay_receiver" cfg.providers implies services.avahi.openFirewall = true because nixos/avahi defaults to that.

That, too.
