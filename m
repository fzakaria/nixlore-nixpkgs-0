From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: set system defaults dir to /etc/podman-desktop
Date: Thu, 04 Dec 2025 13:15:07 +0000
Message-ID: <466963.c3612208715@nixpkgs.nixlore.dev>
In-Reply-To: <466963@nixpkgs.nixlore.dev>
References: <466963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466963#issuecomment-3612208715
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **On MacOS**, `/Library/Application Support/io.podman_desktop.PodmanDesktop` is used. `/Library/Application Support` is always present, so I don't think we need to change it.

Understood, indeed this shouldn’t be changed then.

> One concern I have around the change is that the upstream documentation that you linked to documents the `/usr/share/` path, and if we were to switch to `/etc/`, a) we may break whoever already uses the feature with the current default path - if they went with creating the missing directory hierarchy; b) more importantly, the change will no longer be discoverable. This may be mitigated by a NixOS module, but not sure about users running the package on different distros.

Oh yeah, I didn’t think at all about use cases of this package outside of NixOS.

> Ideally, the upstream project would adapt a hierarchy of admin configuration locations. E.g. they could first read `/etc`, then `/usr/share/`, then user config (for locked settings). Even outside of Nix context, such behavior could also be useful since a packager could then ship a "stock" `/usr/share/` config but let a local admin to override it via `/etc`. I wonder if we should bring this up with upstream...

You’re definitely right, this would better be handled upstream, but I think we should provide a good rationale as to why this change would be needed.

At first, I would go with citing the FHS spec that states about [`/etc`’s purpose](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch03s07.html#purpose6):

> The `/etc` hierarchy contains configuration files. A "configuration file" is a local file used to control the operation of a program; it must be static and cannot be an executable binary.

As opposed to [`/usr`’s purpose](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch04.html#purpose18):

> `/usr` is the second major section of the filesystem. `/usr` is shareable, read-only data. That means that `/usr` should be shareable between various FHS-compliant hosts and must not be written to. Any information that is host-specific or varies with time is stored elsewhere.

---

Does that sound good to you?
