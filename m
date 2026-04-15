From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $out/share/pixmaps isn't in line with freedesktop specification
Date: Wed, 15 Apr 2026 21:04:34 +0000
Message-ID: <428824.c4255463416@nixpkgs.nixlore.dev>
In-Reply-To: <428824@nixpkgs.nixlore.dev>
References: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4255463416
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reading the spec at <https://specifications.freedesktop.org/icon-theme/latest/>, I noticed it already explicitly names `$XDG_DATA_DIRS/icons/$name.$extension` as fallback path. Where we currently move these to 1024x1024 or even have a size larger than 1024px, we _should_ be moving these to `$out/share/icons/` directly instead (no hicolor, no size in path).

They state in the spec:
```c
FindIcon(icon, size, scale) {
  filename = FindIconHelper(icon, size, scale, user selected theme);
  if filename != none
    return filename

  filename = FindIconHelper(icon, size, scale, "hicolor");
  if filename != none
    return filename

  return LookupFallbackIcon (icon)
}
```
Where
```c
LookupFallbackIcon (iconname) {
  for each directory in $(basename list) {
    for extension in ("png", "svg", "xpm") {
      if exists directory/iconname.extension
        return directory/iconname.extension
    }
  }
  return none
}
```
And `list` is defined as:

> $HOME/.icons (for backwards compatibility), in $XDG_DATA_DIRS/icons and in /usr/share/pixmaps (in that order)
