From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quake-shareware: init at 1.06
Date: Sat, 21 Mar 2026 12:25:24 +0000
Message-ID: <501176.c4103235774@nixpkgs.nixlore.dev>
In-Reply-To: <501176@nixpkgs.nixlore.dev>
References: <501176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176#issuecomment-4103235774
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I _think_ that all our source ports currently don't do anything but throw an error when you open them from the desktop since they don't really look for the paks, and if you want to use mods you'd have to set -game somehow anyway.

Correct. They currently error out and assume the user will set the basedir. There's some value having usable data (similar to `freedoom` being added by default to Doom ports). In reality, everyone's probably going to be using the proprietary game data anyway.

I'd personally not use this package as there's never really been precedence in nixpkgs to have packages for proprietary game data. They do exist, like [celestegame](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ce/celestegame/package.nix) and [balatro](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ba/balatro/package.nix). I don't mean to dismay you in any way, it's just a hard issue that's easily worked around by just allowing proprietary game data be non-declarative. Believe me, I'd be all in if there was an elegant and flexible way to nix-ify game files, but it's a lot of effort currently when you can just extract some files somewhere or run an installer manually and document how to do that in the future. [That's what I do](https://github.com/keenanweaver/nix-config#set-up-games).

Regarding the expression, I think it looks pretty good, but you have to factor in differing hashes for the pak file. GOG's Quake: The Offering compared to GOG's Quake Remastered for instance:

```
  File: /home/keenan/Games/quake/quake-1/original/id1/PAK0.PAK
  Size: 18689235        Blocks: 36504      IO Block: 4096   regular file
Device: 0,70    Inode: 484929      Links: 1
Access: (0644/-rw-r--r--)  Uid: ( 1000/  keenan)   Gid: (  100/   users)
Access: 2026-03-20 08:26:24.636442016 -0500
Modify: 1996-10-01 11:25:58.000000000 -0500
Change: 2025-11-09 15:25:45.377144954 -0600
 Birth: 2025-08-22 07:23:08.738538709 -0500
```
SRI: `sha256-NanFXl5aKEoVmtKmLg6N7yPYKVYf4vVOtALbwKmpRq8=`
```
  File: /home/keenan/Games/quake/quake-1/enhanced/id1/pak0.pak
  Size: 180815252       Blocks: 353080     IO Block: 4096   regular file
Device: 0,70    Inode: 485192      Links: 1
Access: (0644/-rw-r--r--)  Uid: ( 1000/  keenan)   Gid: (  100/   users)
Access: 2026-03-21 07:17:06.638579408 -0500
Modify: 2022-12-15 07:35:34.000000000 -0600
Change: 2025-11-09 15:25:45.383145065 -0600
 Birth: 2025-08-22 07:23:12.678601238 -0500
```
SRI: `sha256-E+dTLaBmqxnZUfHKHSMUr5SrdcfhVr12AG0znhLLUu0=`

That could differ from Steam and retail releases. I can confirm my PAK1 is the same as yours.
