From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix pkg-config wayland and zlib dependencies
Date: Fri, 19 Dec 2025 17:18:52 +0000
Message-ID: <472434.c3675898993@nixpkgs.nixlore.dev>
In-Reply-To: <472434@nixpkgs.nixlore.dev>
References: <472434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472434#issuecomment-3675898993
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Could you patch the meson files instead, it should be clearer diff and more easily upstreamable ([example](https://gitlab.gnome.org/GNOME/gimp/-/merge_requests/2037)).

Also, are you sure all of those changes are required? I only see the following:
```ShellSession
$ rg 'include.+<wayland' (nix-build -A gtk3.dev)/include/
/nix/store/r9qybwam7v4sj4b6jyavb7dm97hhprm9-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/wayland/gdkwaylanddevice.h
27:#include <wayland-client.h>

/nix/store/r9qybwam7v4sj4b6jyavb7dm97hhprm9-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/wayland/gdkwaylandwindow.h
27:#include <wayland-client.h>

/nix/store/r9qybwam7v4sj4b6jyavb7dm97hhprm9-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/wayland/gdkwaylanddisplay.h
27:#include <wayland-client.h>
```
