From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: cannot sign in
Date: Wed, 09 Sep 2026 06:36:32 +0000
Message-ID: <550217.c5597191335@nixpkgs.nixlore.dev>
In-Reply-To: <550217@nixpkgs.nixlore.dev>
References: <550217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550217#issuecomment-5597191335
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, interesting. You mentioned #494847, have you tried probing around your xdg mime stuff?
`xdg-mime query default x-scheme-handler/io.element.desktop`
`xdg-open 'io.element.desktop:/vector/webapp/?loginToken=test'   # should focus an Element window`
`grep -rl io.element.desktop /run/current-system/sw/share/applications/`

This is actually why I asked if you were using `nix run` or `nix shell`, since that executes the binaries directly without putting this specific store path's `$out/share/applications` in `XDG_DATA_DIRS`. Have you tried installing element-desktop via `environment`?

I can't make sense of Firefox saying there is no handler for `https://` since firefox itself should handle that protocol if no other handler is registered.
