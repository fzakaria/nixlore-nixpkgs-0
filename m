From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome-keyring: drop cap_ipc_lock wrapper
Date: Sun, 06 Dec 2026 19:55:59 +0000
Message-ID: <579163.c7463837652@nixpkgs.nixlore.dev>
In-Reply-To: <579163@nixpkgs.nixlore.dev>
References: <579163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579163#issuecomment-7463837652
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main concern I see if that if the user hits `RLIMIT_MEMLOCK`, it seems like it will still allocate using insecure memory.
https://gitlab.gnome.org/GNOME/gnome-keyring/-/blob/main/daemon/gkd-capability.c#L119

It seems that it will not warn if the limit is set to 256Kb as that is deemed "practically enough". We don't seem to explicitly set this anywhere, so on my systems it is 8Kb (`ulimit -l`) which I assume is the default.
https://gitlab.gnome.org/GNOME/gnome-keyring/-/blob/main/daemon/gkd-capability.c#L55

But other than that, this seems to be great.
