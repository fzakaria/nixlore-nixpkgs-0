From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nocturne: 1.2.1 -> 1.2.2
Date: Fri, 05 Jun 2026 13:17:04 +0000
Message-ID: <527518.r4436546988@nixpkgs.nixlore.dev>
In-Reply-To: <527518@nixpkgs.nixlore.dev>
References: <527518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527518#pullrequestreview-4436546988
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Various image format libraries are missing, which results in cover art failing to load:
```
ERROR   [navidrome.py | getCoverArt] can't convert image from 3K9y9SafD7G7fsHYqQMY3p: gdk-pixbuf-error-quark: Unrecognized image file format (3)
```

This pattern seems to be common in nixpkgs to resolve it:

```nix
  postInstall = ''
    export GDK_PIXBUF_MODULE_FILE="${
      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
        extraLoaders = [
          librsvg
          webp-pixbuf-loader
          libavif
          libheif.lib
        ];
      }
    }"
  '';
```
