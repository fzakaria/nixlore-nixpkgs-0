From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archisteamfarm: rename, move to by-name
Date: Mon, 02 Feb 2026 01:29:03 +0000
Message-ID: <485695.r3736965225@nixpkgs.nixlore.dev>
In-Reply-To: <485695@nixpkgs.nixlore.dev>
References: <485695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485695#pullrequestreview-3736965225
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails on here but passes on master and I'm not sure about why: nothing uses `pname`, maybe some dotnet implementation depends on it?
```console
nixpkgs ❯ nix-diff /nix/store/hqhswprraa0n5m6l9vjrwrw1q65f49y3-ArchiSteamFarm-6.3.1.6.drv /nix/store/4acgqg14qa4kyywxyq3w5dcxa180wmwz-archisteamfarm-6.3.1.6.drv
- /nix/store/hqhswprraa0n5m6l9vjrwrw1q65f49y3-ArchiSteamFarm-6.3.1.6.drv:{out}
+ /nix/store/4acgqg14qa4kyywxyq3w5dcxa180wmwz-archisteamfarm-6.3.1.6.drv:{out}
• The environments do not match:
    name=ArchiSteamFarm-6.3.1.6 -> archisteamfarm-6.3.1.6
    pname=ArchiSteamFarm -> archisteamfarm
```

Old log:
```console
Publishing plugin ArchiSteamFarm.OfficialPlugins.SteamTokenDumper
  ArchiSteamFarm.OfficialPlugins.SteamTokenDumper -> /nix/store/v944dvbv4psmnx6pmshh6a9pnp6s1jg4-ArchiSteamFarm-6.3.1.6/lib/ArchiSteamFarm/plugins/ArchiSteamFarm.OfficialPlugins.SteamToken>
installed wrapper to /nix/store/v944dvbv4psmnx6pmshh6a9pnp6s1jg4-ArchiSteamFarm-6.3.1.6/bin/ArchiSteamFarm
Finished dotnetInstallHook
Running phase: dotnetFixupPhase
@nix { "action": "setPhase", "phase": "dotnetFixupPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/v944dvbv4psmnx6pmshh6a9pnp6s1jg4-ArchiSteamFarm-6.3.1.6
checking for references to /build/ in /nix/store/v944dvbv4psmnx6pmshh6a9pnp6s1jg4-ArchiSteamFarm-6.3.1.6...
patching script interpreter paths in /nix/store/v944dvbv4psmnx6pmshh6a9pnp6s1jg4-ArchiSteamFarm-6.3.1.6
```

New log:
```console
Publishing plugin ArchiSteamFarm.OfficialPlugins.SteamTokenDumper
  ArchiSteamFarm.OfficialPlugins.SteamTokenDumper -> /nix/store/qf8g0bh02avzkg3srfc8b1y7jb7xwyp1-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/plugins/ArchiSteamFarm.OfficialPlugins.SteamToken>
chmod: cannot access '/nix/store/qf8g0bh02avzkg3srfc8b1y7jb7xwyp1-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/ArchiSteamFarm.dll': No such file or directory
```

(Sorry for the early approval, I saw you checked the built on x86_64-linux box, I only checked if it builds after the review.)
