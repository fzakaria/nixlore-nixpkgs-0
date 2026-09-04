From: "igorcafe" <igorcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `mkLibretroCore`: make `retroarch` dependency optional
Date: Fri, 04 Sep 2026 01:31:21 +0000
Message-ID: <527255.c5534388017@nixpkgs.nixlore.dev>
In-Reply-To: <527255@nixpkgs.nixlore.dev>
References: <527255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527255#issuecomment-5534388017
X-GitHub-Login: igorcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to break `retroarch.withCores` path:

```nix
symlinkJoin {
  pname = "retroarch-with-cores";
  paths = [ retroarch-bare ] ++ cores;
}
```

Because previously the core resided inside the default output.

You can try using the lib path instead:

```diff
-  paths = [ retroarch-bare ] ++ cores;
+  paths = [ retroarch-bare ] ++ map lib.getLib cores;
```

But it also seems to affect Kodi libretro addons in `pkgs/applications/video/kodi/addons/libretro-*`, because they expect the current output pattern:

```shell
nix build --impure --expr 'let pkgs = import (builtins.getFlake "github:nixos/nixpkgs/pull/527255/head") { system = builtins.currentSystem; }; in pkgs.kodiPackages.libretro-mgba'
```

```
       >   "/nix/store/sspfxadsza6mp66d3f06mpcnn6qq0y0a-libretro-mgba-0-unstable-2026-07-28/lib/retroarch/cores/mgba_libretro.so":
       >   No such file or directory.
       >
```

Check whether you can keep the compatibility with the current style, maybe using symlinks. I think it will be easier than to fix all that.
