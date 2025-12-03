From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: set system defaults dir to /etc/podman-desktop
Date: Wed, 03 Dec 2025 23:50:08 +0000
Message-ID: <466963.c3609311766@nixpkgs.nixlore.dev>
In-Reply-To: <466963@nixpkgs.nixlore.dev>
References: <466963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466963#issuecomment-3609311766
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, I didn't know about this feature. The included patch looks correct in terms of what it's trying to do.

**On MacOS**, `/Library/Application Support/io.podman_desktop.PodmanDesktop` is used. `/Library/Application Support` is always present, so I don't think we need to change it.

**On NixOS**, `/etc` would be definitely more preferred than the current - missing - `/usr/share/` path.

One concern I have around the change is that the upstream documentation that you linked to documents the `/usr/share/` path, and if we were to switch to `/etc/`, a) we may break whoever already uses the feature with the current default path - if they went with creating the missing directory hierarchy; b) more importantly, the change will no longer be discoverable. This may be mitigated by a NixOS module, but not sure about users running the package on different distros.

Ideally, the upstream project would adapt a hierarchy of admin configuration locations. E.g. they could first read `/etc`, then `/usr/share/`, then user config (for locked settings). Even outside of Nix context, such behavior could also be useful since a packager could then ship a "stock" `/usr/share/` config but let a local admin to override it via `/etc`. I wonder if we should bring this up with upstream...

WDYT?
