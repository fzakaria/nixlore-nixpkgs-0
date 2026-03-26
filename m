From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Thu, 26 Mar 2026 17:03:21 +0000
Message-ID: <492341.rc2996398592@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.fbe6eb952a65@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.fbe6eb952a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2996398592
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -54,6 +55,15 @@ in
>        '';
>      };
>  
> +    openFirewall = lib.mkOption {

I feel like `cfg.openFirewall` is in a small identity crisis and I feel like we may want to revisit some of this in a future PR. Not blocking, as I don't really have a good solution to this and I certainly don't want to expand the scope of this PR even more.

Users can use `sendspin` without issue over a websocket, like the frontend does. But the port for the frontend is not actually opened, likely arguing that most would use a reverse-proxy like nginx for that.

And the current implementation is missing other providers like `snapcast`.

But realistically, we can only guess which ports are needed, as the user is able to change most of them in the frontend, even ignoring MASS' whole "port bind retry port+1 logic".

On the other hand `services.avahi.enable = lib.elem "airplay_receiver" cfg.providers` implies `services.avahi.openFirewall = true` because `nixos/avahi` defaults to that.

From a maintainer perspective, this is fine, as I get you thought about this, made some trade-offs and eventually ended up with the current implementation.

But a user, who is unfamiliar with all of this, I would be in for quite a ride.
