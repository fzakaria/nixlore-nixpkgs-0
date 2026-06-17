From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Wed, 17 Jun 2026 16:51:22 +0000
Message-ID: <518061.c4733037751@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4733037751
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It needs to be read before it reads other config files.

agh, that's probably why.

> Could you check if there is a channel-prefs.js in that same directory?

yeah, channel-prefs.js does exist ~~but isn't editable due to nix shenanigans.~~

edit: removed it and recreated it like below but my prefs are still not being loaded...

```nix
      (pkgs.symlinkJoin {
        inherit (librewolf) name pname version meta;
        paths = [librewolf];
        postBuild = ''
          rm -f "$out/lib/librewolf-bin-${librewolf.version}/defaults/pref/channel-prefs.js";

          echo "// This file gets ignored if it doesn't start with a comment." >> "$out/lib/librewolf-bin-${librewolf.version}/defaults/pref/channel-prefs.js";
          echo "pref("app.update.channel", "default");" >> "$out/lib/librewolf-bin-${librewolf.version}/defaults/pref/channel-prefs.js";
          echo "pref("general.config.sandbox_enabled", false);" >> "$out/lib/librewolf-bin-${librewolf.version}/defaults/pref/channel-prefs.js";
        '';
      })
```
