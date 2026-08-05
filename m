From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-settings-daemon: cleanup dependencies
Date: Wed, 05 Aug 2026 20:08:57 +0000
Message-ID: <549502.r4868336229@nixpkgs.nixlore.dev>
In-Reply-To: <549502@nixpkgs.nixlore.dev>
References: <549502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549502#pullrequestreview-4868336229
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `strictDeps`, we need `bashNonInteractive` in `buildInputs`. Otherwise the shebang in `$out/etc/xdg/Xwayland-session.d/00-xrdb` isn't patched and stays `#!/bin/sh`.

Also, do you mind adding `meta.description` and `meta.homepage` from `gnome-settings-daemon48`? I noticed these attributes are missing here but `gnome-settings-daemon48` sets them.

(Note that I haven't tested the binaries on a fresh GNOME system yet. I noticed some differences in the wrappers in `libexec`, so it's probably a good idea to check whether everything still works as it should.)
