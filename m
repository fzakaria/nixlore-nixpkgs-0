From: "NicoWeio" <NicoWeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-watcher-media-player: init at 1.1.1
Date: Tue, 06 Jan 2026 21:03:11 +0000
Message-ID: <456584.c3716342497@nixpkgs.nixlore.dev>
In-Reply-To: <456584@nixpkgs.nixlore.dev>
References: <456584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456584#issuecomment-3716342497
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom visualization also works. Here's how I set it up in home-manager:
```nix
  services.activitywatch = {
    enable = true;
	  settings.custom_static = {
	      aw-watcher-media-player = "${awMediaPlayerPkgs.aw-watcher-media-player}/share/aw-watcher-media-player/visualization";
	    };
	};
```

I needed to manually `systemctl --user restart activitywatch` though.
