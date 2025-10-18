From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: patch trigger paths
Date: Sat, 18 Oct 2025 05:57:57 +0000
Message-ID: <453115.rc2441594161@nixpkgs.nixlore.dev>
In-Reply-To: <453115@nixpkgs.nixlore.dev>
References: <453115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453115#discussion_r2441594161
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/fix-trigger-paths.patch b/pkgs/by-name/fl/flatpak/fix-trigger-paths.patch
> @@ -0,0 +1,39 @@
> [...]
> ++++ b/triggers/gtk-icon-cache.trigger	2025-10-18 11:48:35.308576967 +0900
> +@@ -1,10 +1,10 @@
> + #!/bin/sh
> + 
> +-if command -v gtk-update-icon-cache >/dev/null && test -d "$1/exports/share/icons/hicolor"; then
> +-    cp /usr/share/icons/hicolor/index.theme "$1/exports/share/icons/hicolor/"
> ++if test -d "$1/exports/share/icons/hicolor"; then
> ++    @coreutils@/bin/cp @hicolorIconTheme@/share/icons/hicolor/index.theme "$1/exports/share/icons/hicolor/"

With this `hicolor-icon-theme` substitution being the exception

But it could still be done slightly better via

```nix
{
  postPatch = ''
    substituteInPlace triggers/gtk-icon-cache.trigger \
      --replace-fail '/usr/share/icons/hicolor/index.theme' '${pkgs.hicolor-icon-theme}/share/icons/hicolor/icon.theme}'
  '';
}
```

And bonus points: it may be worth considering changing this path to `/run/current-system/sw/share` instead, as the `hicolor-icon-theme` used in the package may differ from that of the systems - which is a bit weird in this context as triggers are meant to affect the state of the current system
