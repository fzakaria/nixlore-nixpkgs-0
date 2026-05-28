From: "shibahex" <shibahex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] partydeck: init at 0.8.6
Date: Thu, 28 May 2026 06:11:05 +0000
Message-ID: <522351.c4561275301@nixpkgs.nixlore.dev>
In-Reply-To: <522351@nixpkgs.nixlore.dev>
References: <522351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522351#issuecomment-4561275301
X-GitHub-Login: shibahex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay after debugging, reading partydeck issues (theres no docs) and testing on different games I got rocket league to sucessfully launch. When creating a handler I cannot use "emulate steam client" as you get
```
bwrap: Can't find source path /nix/store/pav4zhk1lxjl7a547r9l5psidhc63f8z-partydeck-0.8.6/share/partydeck/goldberg/win: No such file or directory
```
when adding a game YOU HAVE TO set the Executable in handler settings, I wasn't doing this at first. also for steam native like left 4 dead 2 and counter-strike source the native steam start up scripts kept erroring on me

If the game fails or you close it it goes through these errors
```
erminate called without an active exception
(EE) failed to read Wayland events: Broken pipe
/home/shiba/.local/share/partydeck/tmp/game-0 is a mountpoint
umount: /home/shiba/.local/share/partydeck/tmp/game-0: must be superuser to unmount.
[partydeck] Error removing tmp directory: Unmounting /home/shiba/.local/share/partydeck/tmp/game-0 failed
Failed removing tmp directory
=============================
Unmounting /home/shiba/.local/share/partydeck/tmp/game-0 failed
```
and I have to manually
```
sudo umount -l /home/shiba/.local/share/partydeck/tmp/game-0
```
At the end of the day I had this package running
- Native Linux Apps like thunar and glxgears
- Rocket League

 the problems
- Fails to unmount games
- Fails to find goldberg fork for emulating steam client
- Couldnt get cs source or l4d2 to work (it was always the steam executable .sh script erroring, NOT the package's fault)

I fixed the goldberg errors by doing this
```nix
...
let
  goldberg = fetchurl {
    url = "https://github.com/Detanup01/gbe_fork/releases/download/release-2026_05_19/emu-linux-release.tar.bz2";
    hash = "sha256-ibyffgqD9twKUFH8DzQsnF+/kEPv5XS1cHk6TeGjoE4=";
  };
  goldberg-win = fetchurl {
    url = "https://github.com/Detanup01/gbe_fork/releases/download/release-2026_05_19/emu-win-release-vs22.7z";
    hash = "sha256-RxEzP7c99oLI4y62yA8XwDdk0Ic8rTJ9DMisQr79vi8=";
  };
in
{
...
  nativeBuildInputs = [
    makeBinaryWrapper
    pkg-config
    _7zz
  ];
...
  postInstall = ''
    install -Dm644 res/*.js -t $out/share/partydeck
    install -Dm644 res/*.png -t $out/share/partydeck
    install -Dm755 res/GamingModeLauncher.sh -t $out/share/partydeck

    mkdir -p $out/share/partydeck/goldberg/linux32
    mkdir -p $out/share/partydeck/goldberg/linux64
    tar -xjf ${goldberg} --strip-components=3 -C $out/share/partydeck/goldberg/linux32/ release/regular/x86/
    tar -xjf ${goldberg} --strip-components=3 -C $out/share/partydeck/goldberg/linux64/ release/regular/x64/
    7zz x ${goldberg-win} -o"$out/share/partydeck/goldberg/win" -y
  '';
}
```
Heres the handler I got working:
https://github.com/user-attachments/assets/0d79e389-a811-4eaa-98fc-82cb010a3920

I do think this package is working beside the goldberg fork not being in out/share/partydeck. And maybe the failing unmounts, although im not sure if the package is even causing that.

curious to know if people are experiencing the mounting issues, and if l4d2 works for anyone.

EDIT:
Found a fork with a nix flake that fixes the mounting issues and also fixed dark souls 3 and sandstorm.
(https://github.com/cseelhoff/partydeck/blob/main/flake.nix) this repo by @cseelhoff. Hope this can help solve the problems. even commenting out hardeningDisable, it still unmounts fine. And not sure if the mounting issues were related to dark souls because the error was "terminate called without an active exception" but its fixed in the fork I linked.

I think if you add my patch and also can fix the unmounting issues the package will be 100% working and everything else is just user error or bugs within the program.
