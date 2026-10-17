From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blackbox-terminal: 0.14.0-unstable-2025-08-29 -> 0.15.2
Date: Sat, 17 Oct 2026 08:49:04 +0000
Message-ID: <567193.c6231936815@nixpkgs.nixlore.dev>
In-Reply-To: <567193@nixpkgs.nixlore.dev>
References: <567193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567193#issuecomment-6231936815
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, that's new. I'm also getting HTTP 406 now, even in the browser, but only when I haven't visited a regular gitlab.gnome.org site yet (e.g. https://gitlab.gnome.org/raggesilver/blackbox).

I've narrowed it down to the `_gitlab_session` cookie needing to be set. So with
```shell
curl -ILb "_gitlab_session=<...>" 'https://gitlab.gnome.org/api/v4/projects/raggesilver%2Fblackbox/repository/archive.tar.gz?sha=v0.15.2'
```
I'm getting HTTP 200 again.

Interestingly, I'm only seeing this behavior for "personal" namespaces. A few examples (not sending the cookie):

- `GNOME/libadwaita`: 200
- `World/health`: 200
- `Archive/gdk-pixbuf-xlib`: 200
- `Infrastructure/gimp-web`: 200
- `raggesilver/blackbox`: 406
- `raggesilver/marble`: 406
- `jjardon/jhbuild`: 406
- `guidog/libgnome-volume-control`: 406
- `ilhooq/bookup`: 406
- `pwithnall/libglib-testing`: 406

This is a bigger problem and multiple packages in nixpkgs are affected by it. I'm going to reach out to the GNOME infra team, maybe they can clarify.

For now, I'm going to use `forceFetchGit` as a workaround.
