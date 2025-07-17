From: "asumbek" <asumbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: connman-gtk
Date: Thu, 17 Jul 2025 20:35:52 +0000
Message-ID: <426206.c3085396936@nixpkgs.nixlore.dev>
In-Reply-To: <426206@nixpkgs.nixlore.dev>
References: <426206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426206#issuecomment-3085396936
X-GitHub-Login: asumbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround for the build failure:
```nix
connman-gtk.overrideAttrs (
  final: prev: {
    version = "0-unstable-6-16-2018";
    src = fetchFromGitHub {
      owner = "jgke";
      repo = "connman-gtk";
      rev = "b72c6ab3bb19c07325c8e659902b046daa23c506";
      hash = "sha256-6lX6FYERDgLj9G6nwnP35kF5x8dpRJqfJB/quZFtFzM=";
    };
    nativeBuildInputs = [
      meson
      ninja
      pkg-config
      python3Packages.python
      intltool
      wrapGAppsHook3
    ];
    preConfigure = null;
    postPatch = ''
      substituteInPlace ./data/meson.build \
        --replace-warn "'meson_post_install.py'" "'python3', '../data/meson_post_install.py'"
    '';
  }
)
```
