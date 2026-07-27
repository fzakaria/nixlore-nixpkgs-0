From: "jdannenberg" <jdannenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: UI renders no text
Date: Mon, 27 Jul 2026 08:29:45 +0000
Message-ID: <546204.c5089056467@nixpkgs.nixlore.dev>
In-Reply-To: <546204@nixpkgs.nixlore.dev>
References: <546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546204#issuecomment-5089056467
X-GitHub-Login: jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the issue.

> Firefox run is safe mode is fine.

I can't confirm that. safe mode does not work for me.

I can confirm that the commit before https://github.com/NixOS/nixpkgs/pull/545437 (I'm also on nixos-26.05) works, so adding an overlay for firefox and firefox-unwrapped to `a3b975b22c917516129ccdae0d50336ba6cfbf41` works.

`nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/a3b975b22c917516129ccdae0d50336ba6cfbf41.tar.gz -p firefox`
works **not (edit)** for me. EDIT: This only works if overlay is in place, being on nixos-26.05 and trying this also has text missing.

Thank you for noticing @drzero42 ; initially I downgraded to 152.0.6 which also worked.

What also works is `MOZ_ENABLE_WAYLAND=0 firefox` if that helps.
