From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord-canary: stuck at installing update with openasar enabled
Date: Thu, 30 Apr 2026 16:47:23 +0000
Message-ID: <515106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515106
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

With the package `discord-canary` of `nixpkgs` @ 1c3fe55 with override `withOpenASAR = true;`, the app gets stuck in the initial update installation phase and never actually launches.

### Steps to reproduce
```console
$ timeout 10 script -c "NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1 nix run --expr '(import (fetchTarball \"https://github.com/NixOS/nixpkgs/archive/1c3fe55.tar.gz\") {}).discord-canary.override { withOpenASAR = true; }' --impure"
```
The `timeout 10` is there just for de-duplication as the logs repeat frequently.

### Expected behaviour

Discord Canary finishes updating at some point, and launches normally.

### Screenshots

https://github.com/user-attachments/assets/ae856a3b-68d4-4181-b3d6-e62be6b8ad66

I also noticed the numbers always seem out-of-bounds, no matter what the total number is (I've seen "13 of 12", "11 of 10", etc). The update number seem to also change very quickly and then stop, the pattern repeating every time the logs also repeat.

### Relevant log output
```console
Script started on 2026-04-30 23:23:42+07:00 [COMMAND="NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1 nix run --expr '(import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/1c3fe55.tar.gz") {}).discord-canary.override { withOpenASAR = true; }' --impure" TERM="foot" TTY="/dev/pts/1" COLUMNS="97" LINES="29"]

[0m[K
[K[Nix] Disabling updates already done
[[38;2;88;101;242mOpenAsar[0m > Init] OpenAsar 0-unstable-2026-04-18
[[38;2;88;101;242mOpenAsar[0m > Settings] /home/fdl/.config/discordcanary/settings.json { SKIP_HOST_UPDATE: [33mtrue[39m }
[[38;2;88;101;242mOpenAsar[0m > BuildInfo] { newUpdater: [33mtrue[39m, releaseChannel: [32m'canary'[39m, version: [32m'1.0.962'[39m }
[[38;2;88;101;242mOpenAsar[0m > Modules] Checking
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_cloudsync [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_desktop_core [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_dispatch [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_erlpack [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_game_utils [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_krisp [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_modules [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_rpc [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_spellcheck [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_utils [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_voice [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_zstd [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_cloudsync   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_cloudsync@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_krisp   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_krisp@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_game_utils   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_game_utils@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_desktop_core   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_desktop_core@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_erlpack   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_erlpack@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_dispatch   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_dispatch@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_modules   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_modules@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_voice   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_voice@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_zstd   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_zstd@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_rpc   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_rpc@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_utils   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_utils@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_spellcheck   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_spellcheck@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Checking
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_cloudsync [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_desktop_core [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_dispatch [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_erlpack [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_game_utils [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_krisp [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_modules [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_rpc [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_spellcheck [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_utils [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_voice [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_zstd [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_game_utils   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_game_utils@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_utils   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_utils@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_cloudsync   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_cloudsync@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_erlpack   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_erlpack@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_voice   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_voice@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_zstd   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_zstd@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_desktop_core   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_desktop_core@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_modules   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_modules@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_spellcheck   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_spellcheck@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_dispatch   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_dispatch@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_rpc   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_rpc@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_krisp   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_krisp@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Checking
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_cloudsync [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_desktop_core [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_dispatch [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_erlpack [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_game_utils [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_krisp [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_modules [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_rpc [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_spellcheck [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_utils [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_voice [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_zstd [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_voice   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_voice@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_modules   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_modules@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_game_utils   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_game_utils@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_zstd   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_zstd@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_rpc   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_rpc@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_erlpack   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_erlpack@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_cloudsync   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_cloudsync@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_krisp   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_krisp@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_desktop_core   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_desktop_core@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_utils   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_utils@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_dispatch   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_dispatch@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_spellcheck   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_spellcheck@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Checking
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_cloudsync [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_desktop_core [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_dispatch [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_erlpack [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_game_utils [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_krisp [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_modules [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_rpc [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_spellcheck [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_utils [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_voice [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_zstd [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_cloudsync   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_cloudsync@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_rpc   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_rpc@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_dispatch   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_dispatch@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_spellcheck   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_spellcheck@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_modules   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_modules@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_krisp   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_krisp@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_game_utils   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_game_utils@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_utils   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_utils@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_voice   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_voice@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_zstd   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_zstd@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_erlpack   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_erlpack@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_desktop_core   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_desktop_core@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Checking
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_cloudsync [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_desktop_core [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_dispatch [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_erlpack [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_game_utils [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_krisp [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_modules [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_rpc [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_spellcheck [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_utils [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_voice [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Update: discord_zstd [33m1[39m -> [90mundefined[39m
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_game_utils   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_game_utils-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_game_utils@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_spellcheck   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_spellcheck-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_spellcheck@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_voice   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_voice-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_voice@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_cloudsync   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_cloudsync-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_cloudsync@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_rpc   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_rpc-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_rpc@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_krisp   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_krisp-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_krisp@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_dispatch   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_dispatch-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_dispatch@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_modules   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_modules-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_modules@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_desktop_core   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_desktop_core-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_desktop_core@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_erlpack   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_erlpack-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_erlpack@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_zstd   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_zstd-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_zstd@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Failed install discord_utils   End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip or
        /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip.zip, and cannot find /home/fdl/.config/discordcanary/1.0.962/modules/pending/discord_utils-undefined.zip.ZIP, period.

[[38;2;88;101;242mOpenAsar[0m > Modules] Finished discord_utils@undefined
[[38;2;88;101;242mOpenAsar[0m > Modules] Checking
(node:395643) UnhandledPromiseRejectionWarning: SyntaxError: Unexpected token 'e', "error code: 1015" is not valid JSON
    at JSON.parse (<anonymous>)
    at checkModules (/nix/store/na3x5fz8sq099m6kvgnaj59qg5p7i3qn-discord-canary-1.0.962/opt/DiscordCanary/resources/app.asar/updater/moduleUpdater.js:1:2402)
    at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
    at async Promise.all (index 0)
    at async exports.checkForUpdates (/nix/store/na3x5fz8sq099m6kvgnaj59qg5p7i3qn-discord-canary-1.0.962/opt/DiscordCanary/resources/app.asar/updater/moduleUpdater.js:1:4929)
(Use `DiscordCanary --trace-warnings ...` to show where the warning was created)
(node:395643) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)

Script done on 2026-04-30 23:23:54+07:00 [COMMAND_EXIT_CODE="0"]
```
### Additional context

- I've made sure to run `rm -rf ~/.config/discordcanary/` before running the reproducer to isolate any faulty configuration that might have been causing the issue.
- I have confirmed that just using the `discord-canary` package without the OpenASAR override results in the expected behaviour.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOS, 26.05 (Yarara), 26.05.20260427.1c3fe55`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source`

### Notify maintainers

@Artturin @FlameFlag @Infinidoge @jopejoe1 @Scrumplex

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515106
