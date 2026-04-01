From: "ninjack-dev" <ninjack-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Appears as "electron" After Launch
Date: Wed, 01 Apr 2026 03:35:23 +0000
Message-ID: <505078.c4167190319@nixpkgs.nixlore.dev>
In-Reply-To: <505078@nixpkgs.nixlore.dev>
References: <505078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505078#issuecomment-4167190319
X-GitHub-Login: ninjack-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince123 Ah, you beat me to it. I just made a simple override for myself:
```nix
(obsidian.overrideAttrs (
  final: prev: {
    nativeBuildInputs = prev.nativeBuildInputs ++ [
      asar
      jq
    ];
    postPatch = ''
      mkdir app
      asar extract ./resources/app.asar ./app
      mv ./app/package.json ./package.json.old
      jq '.desktopName = "obsidian"' ./package.json.old > ./app/package.json
      asar pack ./app ./resources/app.asar
      rm -r ./app ./package.json.old
    '';
  }
))
```
I notified the Obsidian devs in their Discord outlining the proper fix, so hopefully a first-party solution will be coming soon which would render this obsolete. Not sure if it's worth merging into Nixpkgs given that it's a temporary fix (and those affected by it can use this override if they need it), but I'll let others be the judge of that. Should render #505407 obsolete at the bare minimum.

~~By the way, I'd be careful with the direct modification using `jq '...' file.json > file.json`, it often will wipe the file contents before it can be read by JQ. Glad it worked for you but it's bitten me before, which is why I copied it here.~~
