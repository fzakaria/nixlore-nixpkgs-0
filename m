From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Mon, 19 Jan 2026 00:25:57 +0000
Message-ID: <474696.c3765938571@nixpkgs.nixlore.dev>
In-Reply-To: <474696@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#issuecomment-3765938571
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryand56 This seems to work for me but I'd like to add that it seems opening the `.desktop` doesn't work but adding this to the `installPhase` or `fixupPhase` should fix it, feel free to throw it in this PR.
```sh
substituteInPlace $out/share/applications/net.shadps4.shadps4-qtlauncher.desktop \
  --replace-fail 'Exec=shadPS4QtLauncher' "Exec=''${!outputBin}/bin/shadps4-qt"
```

Also it seems audio doesn't work for me, not sure if this is an issue with upstream shadPS4 or not though.

EDIT:

It looks like it couldn't find the audio libraries so there was no audio. This seems to fix it for me but I'm not sure this is the best way to do this.
```nix
qtWrapperArgs = [
  "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [libpulseaudio pipewire]}"
];
```
