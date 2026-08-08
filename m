From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domoticz: 2026.2-unstable-2026-07-09 -> 2026.3
Date: Sat, 08 Aug 2026 15:26:29 +0000
Message-ID: <548931.rc3740958036@nixpkgs.nixlore.dev>
In-Reply-To: <548931.patch.b4c4b65a75e6@nixpkgs.nixlore.dev>
References: <548931@nixpkgs.nixlore.dev> <548931.patch.b4c4b65a75e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548931#discussion_r3740958036
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix

Not sure if this is a new issue in the 2026.x builds, but I need to copy the dzVents folder here as well:

```suggestion
    cp -r $src/dzVents $out/share/domoticz/
```

Otherwise, domotics's event system will write an error to journalctl once per minute for me:
```
Error: EventSystem: in /nix/store/8jhn1nfn5i6d8j4qhn2nkq4qw0n4gsar-domoticz-2026.3/share/domoticz/dzVents/runtime/dzVents.lua: cannot open /nix/store/8jhn1nfn5i6d8j4qhn2nkq4qw0n4gsar-domoticz-2026.3/share/domoticz/dzVents/runtime/dzVents.lua: No such file or directory
```
