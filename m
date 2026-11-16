From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellij-unwrapped: add missing runtime libs
Date: Mon, 16 Nov 2026 11:08:00 +0000
Message-ID: <588966.c6914713570@nixpkgs.nixlore.dev>
In-Reply-To: <588966@nixpkgs.nixlore.dev>
References: <588966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588966#issuecomment-6914713570
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One delta, which I think belongs in this PR: since 0.45/0.46 upstream ships the desktop integration as separate files, documented in `docs/PACKAGING_DESKTOP.md` in the zellij tree:

- `assets/dev.zellij.Zellij.desktop` → `share/applications/`
- `assets/dev.zellij.Zellij.metainfo.xml` → `share/metainfo/`
- `zellij-utils/assets/icons/logo{128,256,512}.png` → `share/icons/hicolor/{128,256,512}x…/apps/dev.zellij.Zellij.png` (renamed)

None of them are installed today, and the entry's `Exec` is `zellij terminal`. It is a handful of `install -Dm644` lines in the same `postInstall` you are already touching.
