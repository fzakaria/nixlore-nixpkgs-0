From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsm: remove wrapping by cherry-picking upstream patch
Date: Tue, 28 Oct 2025 12:04:39 +0000
Message-ID: <449958.c3456137290@nixpkgs.nixlore.dev>
In-Reply-To: <449958@nixpkgs.nixlore.dev>
References: <449958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449958#issuecomment-3456137290
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I think this is still needed because upstream seems to have a bug:
https://github.com/Vladimir-csp/uwsm/blob/master/systemd/user/wayland-session-bindpid%40.service.in#L13
It tests for the `@WAITPID_BIN@` variable, but then just execs waitpid directly. This is what happens on my system:~~

```
uwsm[3413]: Starting hyprland-uwsm.desktop and waiting while it is running...
uwsm_bindpid[3419]: waitpid: line 1: exec: waitpid: not found
systemd[3083]: wayland-session-bindpid@3413.service: Main process exited, code=exited, status=127/n/a
systemd[3083]: wayland-session-bindpid@3413.service: Failed with result 'exit-code'.
systemd[3083]: wayland-session-bindpid@3413.service: Triggering OnFailure= dependencies.
```

Edit: Nevermind, it's unrelated to this. Opened PR upstream to fix it https://github.com/Vladimir-csp/uwsm/pull/175.
