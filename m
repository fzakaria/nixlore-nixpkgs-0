From: "diwangs" <diwangs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Thu, 23 Jul 2026 09:32:51 +0000
Message-ID: <537215.c5056811392@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5056811392
X-GitHub-Login: diwangs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On @ooonea 's point.

1. I agree. While it could be built with FHS env, it doesn't need to. The binaries needed to build and run Claude are pretty bounded and don't self-update. `nixpkgs` already provides nixified version of them and it is more idiomatic to provide them as such (e.g., enabling hardware acceleration by doing `lib.makeLibraryPath [ libglvnd ]` + `${addDriverRunpath.driverLink}/lib`) and not adding additional `bwrap` layer.
2. `LD_LIBRARY_PATH` vs `runtimeDependencies` is not a significant difference IMO. In my experience, `LD_LIBRARY_PATH` doesn't break anything. We could go either way.
3. Some opinion
    - `qemu_kvm`: genuinely useful in making the closure size smaller since it only include host arch (e.g., doesn't bundle `aarch64` in `x86_64` machine).
    - `xorg.libXtst` and `libnotify`: It is listed in the `.deb` "Depends" but not NEEDED (won't be detected by `autoPatchElf`). We could add them just to be conservative.
    - `--ozone-platform-hint` flag is inert in the bundled Electron. Use `--ozone-platform` directly or use `NIXOS_OZONE_WL` if you're using NixOS.
    - `pipewire` and `libayatana-appindicator`: I don't think Claude Desktop depends on them at all? Your agent might be hallucinating...

On some other note, I recently updated my version from 1.17377.1 to 1.24012.0, and there are some notable changes:
- Desktop app_id is renamed from `claude-desktop.desktop` to `com.anthropic.Claude.desktop`. May cause problem if you're using `oo7` but harmless otherwise.
- The main process code is now split. Instead of just `index.js`, it is now distributed among content-hashed chunks (`index.chunk-<hash>.js`). Therefore, any asar-based patch must now additionally search across multiple files for replacement sites.

I'm also willing to co-maintain this package. I'm running GNOME Wayland from `nixpkgs-unstable`, so I could test the package in a bleeding-edge environment.
