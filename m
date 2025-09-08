From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/music-assistant: declared providers not installed due to missing dependencies
Date: Mon, 08 Sep 2025 14:36:48 +0000
Message-ID: <441144.c3266636169@nixpkgs.nixlore.dev>
In-Reply-To: <441144@nixpkgs.nixlore.dev>
References: <441144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441144#issuecomment-3266636169
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @mweinelt, good to hear this is a known issue.

The wording on the `music-assistant.providers` options lead me to think that all the providers could be activated simply by declaring them. If that's not the case, maybe the description should be changed? :)

The workaround you suggested built successfully (with `pkgs.snapcast`, not `snapserver`) but now i have a new error:
```
rpi4 mass[725624]: 2025-09-08 15:27:48.806 ERROR (MainThread) [music_assistant.webserver] Error handling message: config/providers/get_entries: Invalid snapserver version. Expected >= 27 and != 30, got 30
```
Snapcast is not declared anywhere else in my config. I am pulling music-assistant from nixpkgs unstable, but it looks like snapcast is at version 0.30.0 in both 25.05 and unstable right now, according to the [NixOS package search](https://search.nixos.org/packages?channel=25.05&query=snapcast).
