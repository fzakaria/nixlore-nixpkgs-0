From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espeak-ng: Fix mbrola functionality due to broken path
Date: Mon, 13 Jul 2026 14:17:34 +0000
Message-ID: <511135.c4958931189@nixpkgs.nixlore.dev>
In-Reply-To: <511135@nixpkgs.nixlore.dev>
References: <511135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511135#issuecomment-4958931189
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eSpeak cannot find the MBROLA voices.
To fix this i made https://github.com/NixOS/nixpkgs/pull/541467, which is based on your commit.

The test I ran was building espeak with MBROLA's us1 and trying to get eSpeak to use it.
```shell
nix build --impure --expr '
  let
    flake = builtins.getFlake (toString ./.);
    pkgs = flake.legacyPackages.${builtins.currentSystem};
    voices = pkgs.mbrola-voices.override { languages = [ "us1" ]; };
    mbrolaUs1 = pkgs.mbrola.override { mbrola-voices = voices; };
  in
    pkgs.espeak-ng.override { mbrola = mbrolaUs1; }
'
```
```shell
./result/bin/espeak-ng -v mb/mb-us1 "This is a test" -w /tmp/test.wav
Cannot find MBROLA voice file 'us1' in neither of paths:
 - $data_dir/mbrola/us1
 - $data_dir/mbrola/us1/us1
 - $data_dir/mbrola/voices/us1
for any data_dir in XDG_DATA_DIRS=/nix/store/hfdasfd54i3970zf44p7vpmjiv625nay-desktops/share:/home/rasmus/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/home/rasmus/.nix-profile/share:/nix/profile/share:/home/rasmus/.local/state/nix/profile/share:/etc/profiles/per-user/rasmus/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/usr/share:/var/lib/flatpak/exports/share:/home/rasmus/.local/share/flatpak/exports/share
Please install necessary MBROLA voice!
mbrola: FATAL ERROR : cannot find file us1 !
mbrowrap error: mbrola closed stderr and did not exit
Error: Could not load the specified mbrola voice file.
Cannot find MBROLA voice file 'us1' in neither of paths:
 - $data_dir/mbrola/us1
 - $data_dir/mbrola/us1/us1
 - $data_dir/mbrola/voices/us1
for any data_dir in XDG_DATA_DIRS=/nix/store/hfdasfd54i3970zf44p7vpmjiv625nay-desktops/share:/home/rasmus/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/home/rasmus/.nix-profile/share:/nix/profile/share:/home/rasmus/.local/state/nix/profile/share:/etc/profiles/per-user/rasmus/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/usr/share:/var/lib/flatpak/exports/share:/home/rasmus/.local/share/flatpak/exports/share
Please install necessary MBROLA voice!
mbrola: FATAL ERROR : cannot find file us1 !
mbrowrap error: mbrola closed stderr and did not exit
Error: Could not load the specified mbrola voice file.
Error: The specified espeak-ng voice does not exist.
```
