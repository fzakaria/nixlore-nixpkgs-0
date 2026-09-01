From: "igorcafe" <igorcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `mkLibretroCore`: make `retroarch` dependency optional
Date: Tue, 01 Sep 2026 01:26:46 +0000
Message-ID: <527255.r5073066163@nixpkgs.nixlore.dev>
In-Reply-To: <527255@nixpkgs.nixlore.dev>
References: <527255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527255#pullrequestreview-5073066163
X-GitHub-Login: igorcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested here but it seems to break the default retroarch wrapper behavior:

Works:

```shell
nix run nixpkgs#libretro.beetle-supafaust -- rom.zip
```

Doesn't work:

```shell
nix run github:nixos/nixpkgs/pull/527255/head#libretro.beetle-supafaust -- rom.zip
error: unable to execute '/nix/store/4fakjl82ij20s2wzvb2lr6s723rjk0j0-libretro-mednafen-supafaust-0-unstable-2026-08-23-lib/bin/retroarch-mednafen-supafaust': No such file or directory
```

But building it first with `nix build` works normally.
