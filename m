From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: Shotwell icons missing on NixOS 26.05 using Gnome
Date: Sun, 20 Sep 2026 21:13:32 +0000
Message-ID: <565321.c5752701679@nixpkgs.nixlore.dev>
In-Reply-To: <565321@nixpkgs.nixlore.dev>
References: <565321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565321#issuecomment-5752701679
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was fixed in https://github.com/NixOS/nixpkgs/commit/eb55aa40b7106ce0bbfdbb2daf2acfd5c372a4f7 but it's not in stable rn. You can do it in an override like this for now:

```nix
(shotwell.overrideAttrs {
  postInstall = ''
    # Pull in HEIF support.
    # In postInstall to run before gappsWrapperArgsHook.
    export GDK_PIXBUF_MODULE_FILE="${
      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
        extraLoaders = [
          libheif.lib
          librsvg
        ];
      }
    }"
  '';
})
```
the difference is `librsvg`
also pinging maintainer @bobby285271 for visibility, it would be nice to get this backported (I could but probably easier if the maintainer does it/sees it)
