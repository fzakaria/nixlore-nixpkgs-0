From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Wed, 07 Oct 2026 20:49:33 +0000
Message-ID: <547296.c6046585173@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-6046585173
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a similar error in the console. Even if you do provide the library it's missing, it can't run it unless you use something like `nix-ld`.
```
[2026-10-07 15:34:54] Proton Tools: launching winetricks GUI against /home/<user>/.local/share/Steam/steamapps/compatdata/1158850/pfx …
[2026-10-07 15:34:54] Proton Tools winetricks: command: /nix/store/zd1cl4664ixfzl5rh6s6ddvfprasw65y-winetricks-20260125/bin/winetricks --gui
[2026-10-07 15:34:54] Proton Tools winetricks: started (pid 64146).
[2026-10-07 15:35:52] Proton Tools winetricks error: exited after 57.6s with code 1.
[2026-10-07 15:35:52] Proton Tools winetricks: ------------------------------------------------------
[2026-10-07 15:35:52] Proton Tools winetricks: warning: wine cmd.exe /c echo '%AppData%' returned empty string, error message "Could not start dynamically linked executable: wine
[2026-10-07 15:35:52] Proton Tools winetricks: NixOS cannot run dynamically linked executables intended for generic
[2026-10-07 15:35:52] Proton Tools winetricks: linux environments out of the box. For more information, see:
[2026-10-07 15:35:52] Proton Tools winetricks: https://nix.dev/permalink/stub-ld"
[2026-10-07 15:35:52] Proton Tools winetricks: ------------------------------------------------------
```
Will be checking the source code where problem occurs (https://github.com/ChrisDKN/Amethyst-Mod-Manager/blob/a043afe86d9bf1e2d9d1474ce36221b486729563/src/Utils/wine/proton.py#L401) and figure out how to get it to run. I've already provided a patch to use the nixpkgs version of winetricks, so maybe it's some other issue that's causing this error.

There's a relevant issue here that could help: https://github.com/NixOS/nixpkgs/issues/526496. Not having much luck at the moment. Will ask the new gaming team if there's anything similar they've run into...
