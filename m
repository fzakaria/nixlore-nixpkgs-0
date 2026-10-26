From: "legymhueck" <legymhueck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: veracrypt: xpm icon does not render in noctalia launcher
Date: Mon, 26 Oct 2026 10:35:33 +0000
Message-ID: <574140.c6413926217@nixpkgs.nixlore.dev>
In-Reply-To: <574140@nixpkgs.nixlore.dev>
References: <574140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574140#issuecomment-6413926217
X-GitHub-Login: legymhueck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
Thanks for maintaining the package.
I'd like to give you some more details, checked against current `master` (veracrypt 1.26.30):

I ran into the issue of no icons in my (noctalia) launcher and found the following:

- **Not specific to Noctalia:** `installPhase` rewrites upstream's correct `Icon=veracrypt` to `Icon=veracrypt.xpm`. The [Desktop Entry spec](https://specifications.freedesktop.org/desktop-entry-spec/latest/recognized-keys.html) requires `Icon=` to be an icon name without extension or an absolute path, so any launcher that follows the spec fails the same way.
- **Upstream icons exist:** `src/Resources/Icons/` in the source contains `VeraCrypt-{16,22,24,32,48,64,128,256,512,1024}x….png`, `VeraCrypt.svg` and `VeraCrypt-symbolic.svg`; only the 256×256 XPM is installed (to `share/pixmaps`).
- **Hooks are skipped:** `installPhase` has no `runHook preInstall` / `runHook postInstall`, so `postInstall` overrides are silently ignored (that is why my workaround above appends to `installPhase`).

Reproducer:
```sh
NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#veracrypt
ls result/share/icons                                      # does not exist
grep '^Icon' result/share/applications/veracrypt.desktop   # Icon=veracrypt.xpm
```
A possible fix: install the PNGs into `share/icons/hicolor/<size>x<size>/apps/veracrypt.png` and the SVGs into `scalable/apps` and `symbolic/apps`, drop the `--replace-fail "Icon=veracrypt" "Icon=veracrypt.xpm"`, and add the `runHook` calls.

cc @ryand56 (maintainer)

_Disclosure: I used Claude Code (Claude Opus 5.5) to investigate the package and draft this comment; I reviewed it before posting._
