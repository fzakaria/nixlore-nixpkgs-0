From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stremio-linux-shell: Crash due to failure to create mpv: null
Date: Fri, 18 Sep 2026 19:07:21 +0000
Message-ID: <564537.c5734893220@nixpkgs.nixlore.dev>
In-Reply-To: <564537@nixpkgs.nixlore.dev>
References: <564537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564537#issuecomment-5734893220
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A minimal reproducer for me is starting stremio as follows:

```shell
LC_ALL=en_US.UTF-8 stremio
```

Do you have `LC_ALL` set by any chance?

If so, be aware that this overrides pretty much all other localization settings, including [`LC_NUMERIC` we set in the wrapper](https://github.com/NixOS/nixpkgs/blob/d40fcdd5aed5e5be79501c78d1eec31fa481f340/pkgs/by-name/st/stremio-linux-shell/package.nix#L90) as per [upstream's suggestion](https://github.com/Stremio/stremio-linux-shell/blob/fa63b2c5258759fcc1ac9bae9ce23d2e801ae441/flatpak/com.stremio.Stremio.Devel.json#L39). And mpv apparently cannot deal with `LC_NUMERIC` being set to anything other than `C`.

More upstream discussion: https://github.com/Stremio/stremio-linux-shell/issues/91
