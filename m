From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyspread: fix, adopt, modernize
Date: Wed, 31 Dec 2025 02:20:14 +0000
Message-ID: <466075.c3701276041@nixpkgs.nixlore.dev>
In-Reply-To: <466075@nixpkgs.nixlore.dev>
References: <466075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466075#issuecomment-3701276041
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much for the review @Sigmanificient!

I've just thought to test it without my icon theme, and have realised that the app icon is not installed properly.
It's placed in the store in `$out/lib/python3.13/site-packages/pyspread/share/icons/hicolor/svg/pyspread.svg` instead of `$out/share/` so doesn't show up with GNOME.

It also adds its own `.desktop` file in `$out/lib/python3.13/site-packages/pyspread/share/applications/io.gitlab.pyspread.pyspread.desktop` & `$out/pyspread/share/applications/io.gitlab.pyspread.pyspread.desktop`

Not sure if metainfo is supposed to be installed in `$out/share/metainfo/`, but it's installed elsewhere too (`./lib/python3.13/site-packages/pyspread/share/metainfo/io.gitlab.pyspread.pyspread.metainfo.xml`)

I could replace `desktopItems = …;` with:
```nix
postInstall = ''
  install -Dm444 pyspread/share/applications/io.gitlab.pyspread.pyspread.desktop $out/share/applications/io.gitlab.pyspread.pyspread.desktop
  install -Dm444 pyspread/share/icons/hicolor/svg/pyspread.svg $out/share/pixmaps/pyspread.svg
  install -Dm444 pyspread/share/metainfo/io.gitlab.pyspread.pyspread.metainfo.xml $out/share/metainfo/io.gitlab.pyspread.pyspread.metainfo.xml
'';
```
which I've tested to work, but **not sure if there's a cleaner way that avoids duplicated files?**

(installing the icon to `$out/share/icons/hicolor/svg/pyspread.svg` did not work for me on GNOME)
