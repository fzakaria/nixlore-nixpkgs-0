From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Wed, 17 Jun 2026 16:26:56 +0000
Message-ID: <518061.c4732831799@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4732831799
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

didn't seem to work? Tried like so without success:
```nix
  librewolfPatched = pkgs.symlinkJoin {
    inherit (librewolf) name pname version meta;
    paths = [librewolf];
    postBuild = ''
      echo "pref("general.config.sandbox_enabled", false);" > "$out/lib/librewolf-bin-${librewolfPatched.version}/defaults/pref/local-settings.js";
    '';
  };
  ```
https://github.com/user-attachments/assets/ab993b4e-dc00-4b8e-bd37-b276fd2bead9

is it not possible for this pref to go in any other file? extraPrefs normally appends to mozilla.cfg, tried adding it there too but still nothing. changing manually in about:config also couldn't get my new tab page stuff to work.
