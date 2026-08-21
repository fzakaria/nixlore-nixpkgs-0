From: "ToRRent1812" <ToRRent1812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gale: Missing 32-bit libraries to launch modded game
Date: Fri, 21 Aug 2026 21:04:05 +0000
Message-ID: <555197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555197
X-GitHub-Login: ToRRent1812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Launching modded game displays this error, doesn't matter which game.

https://github.com/user-attachments/assets/1c38a987-cb88-44a1-9139-f76ce427c05d

https://github.com/user-attachments/assets/611c847f-987d-4bb5-a3f0-e9ae0f5061e6

### Steps to reproduce

Install gale
Mod a game
Try to launch as modded

### Expected behaviour

Modded game launches

### Screenshots

_No response_

### Relevant log output
```console
2026-08-21T21:02:33.290589Z  INFO gale: version="1.19.0" os="linux"
2026-08-21T21:02:33.313949Z  INFO gale::db: opening database exists=true path=/home/rabbit/.local/share/com.kesomannen.gale/data.sqlite3
2026-08-21T21:02:33.328133Z  INFO gale::game: using cached games list, last commit at 2026-08-09 04:36:44 UTC
2026-08-21T21:02:33.417133Z  INFO gale::thunderstore::cache: no cache file found at /home/rabbit/.local/share/com.kesomannen.gale/riskofrain2/hexium_cache.json
2026-08-21T21:02:33.417698Z ERROR tauri_plugin_deep_link::error: Failed to run OS command `update-desktop-database`: Nie ma takiego pliku ani katalogu (os error 2)
2026-08-21T21:02:33.417714Z  WARN gale: failed to register ror2mm deep link protocol: Nie ma takiego pliku ani katalogu (os error 2)
2026-08-21T21:02:33.417906Z ERROR tauri_plugin_deep_link::error: Failed to run OS command `update-desktop-database`: Nie ma takiego pliku ani katalogu (os error 2)
2026-08-21T21:02:33.417925Z  WARN gale: failed to register gale deep link protocol: Nie ma takiego pliku ani katalogu (os error 2)
2026-08-21T21:02:33.417935Z  INFO gale::cli: running cli with args: ["gale"]
2026-08-21T21:02:33.417970Z  INFO gale: setup done
2026-08-21T21:02:33.585935Z  INFO gale::game: updated games list from github, last commit at 2026-08-09 04:36:44 UTC
2026-08-21T21:02:35.582277Z  INFO gale::profile::launch: found game directory via platform (Steam): /mnt/nvme/SteamLibrary/steamapps/common/Risk of Rain 2
2026-08-21T21:02:35.582414Z  INFO gale::profile::launch: copying to game directory file_name=.doorstop_version to_path=/mnt/nvme/SteamLibrary/steamapps/common/Risk of Rain 2/./.doorstop_version
2026-08-21T21:02:35.582662Z  INFO gale::profile::launch: copying to game directory file_name=winhttp.dll to_path=/mnt/nvme/SteamLibrary/steamapps/common/Risk of Rain 2/./winhttp.dll
2026-08-21T21:02:35.583313Z  INFO gale::profile::launch: copying to game directory file_name=doorstop_config.ini to_path=/mnt/nvme/SteamLibrary/steamapps/common/Risk of Rain 2/./doorstop_config.ini
2026-08-21T21:02:35.583563Z  INFO gale::profile::launch::platform: found steam.sh script at /home/rabbit/.local/share/Steam/steam.sh
2026-08-21T21:02:35.584221Z  INFO gale::profile::launch::linux: wine registry is unchanged
2026-08-21T21:02:35.584232Z  INFO gale::profile::launch: game appears to be running under proton, using proton launch method
2026-08-21T21:02:35.584245Z  INFO gale::profile::launch::mod_loader: doorstop version read: 4
2026-08-21T21:02:35.584425Z  INFO gale::profile::launch: launching game=riskofrain2 command=WINEDLLOVERRIDE="winhttp=n,b" "/home/rabbit/.local/share/Steam/steam.sh" "-applaunch" "632360" "--doorstop-enabled" "true" "--doorstop-target-assembly" "Z:/home/rabbit/.local/share/com.kesomannen.gale/riskofrain2/profiles/Default/BepInEx/core/BepInEx.Preloader.dll"
steam.sh[68776]: Running Steam on nixos 26.05 64-bit
steam.sh[68776]: STEAM_RUNTIME is enabled automatically
setup.sh[68811]: Steam runtime environment up-to-date!
steam-runtime-identify-library-abi: Failed to execute child process ?/sbin/ldconfig? (No such file or directory)
run.sh[68823]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
run.sh[68823]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
rm: /home/rabbit/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libattr.so.1: version `ATTR_1.3' not found (required by rm)
cat: /home/rabbit/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libattr.so.1: version `ATTR_1.3' not found (required by cat)
steam.sh[68776]: Couldn't set up srt-logger, not logging to console-linux.txt
srt-logger[68832]: E: Unable to report ready: Przerwany potok
rm: /home/rabbit/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libattr.so.1: version `ATTR_1.3' not found (required by rm)
rm: /home/rabbit/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libattr.so.1: version `ATTR_1.3' not found (required by rm)
rm: /home/rabbit/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libattr.so.1: version `ATTR_1.3' not found (required by rm)
steam.sh[68776]: Error: You are missing the following 32-bit libraries, and Steam may not run:
libc.so.6
steam-runtime-check-requirements[68847]: W: Child process exited with code 127: /home/rabbit/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/libexec/steam-runtime-tools-0/srt-bwrap: error while loading shared libraries: libcap.so.2: cannot open shared object file: No such file or directory

steam.sh[68776]: Error: Steam now requires user namespaces to be enabled.

This requirement is the same as for Flatpak, which has more detailed
information available:
https://github.com/flatpak/flatpak/wiki/User-namespace-requirements
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8-zen1, NixOS, 26.05 (Yarara), 26.05.8111.5880666fd9eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/xkp57n0micz08p82wrn62lw7s0yh8wri-nixos-26.05/nixos`

### Notify maintainers

@TomaSajt @notohh

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555197
