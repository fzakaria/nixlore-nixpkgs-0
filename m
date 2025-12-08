From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: fails to start mythtv
Date: Mon, 08 Dec 2025 19:13:02 +0000
Message-ID: <468366.c3628626153@nixpkgs.nixlore.dev>
In-Reply-To: <468366@nixpkgs.nixlore.dev>
References: <468366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468366#issuecomment-3628626153
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this in the logs during a crash:

```
Dec 08 19:49:12 nixos cage[1291]: cage: xwayland/xwm.c:592: xwayland_surface_destroy: Assertion `wl_list_empty(&xsurface->events.associate.listener_list)' failed.
Dec 08 19:49:12 nixos systemd-coredump[1342]: Process 1291 (.cage-wrapped) of user 1002 terminated abnormally with signal 6/ABRT, processing...
```

the assertion is located at https://gitlab.freedesktop.org/wlroots/wlroots/-/blob/master/xwayland/xwm.c?ref_type=heads#L593
