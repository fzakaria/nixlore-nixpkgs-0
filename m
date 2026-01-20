From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/splice.nix: remove special treatment for xorg
Date: Tue, 20 Jan 2026 11:08:40 +0000
Message-ID: <481666.c3772326530@nixpkgs.nixlore.dev>
In-Reply-To: <481666@nixpkgs.nixlore.dev>
References: <481666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481666#issuecomment-3772326530
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xsm` is a rebuild, because it now uses the `by-name/tw/twm` package, which is not intended. It was using `xorg.twm`, which is the same as `tab-window-manager`, before.

So we should precede this with a commit to change `xsm`'s `twm -> tab-window-manager`. Then this should become 0 rebuilds.
