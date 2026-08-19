From: "cethien" <cethien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pokemmo-installer: broken / outdated
Date: Wed, 19 Aug 2026 07:39:05 +0000
Message-ID: <554057.c5339008172@nixpkgs.nixlore.dev>
In-Reply-To: <554057@nixpkgs.nixlore.dev>
References: <554057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554057#issuecomment-5339008172
X-GitHub-Login: cethien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~the upsteam package has no forks, quick search havent yield anything useful, closest i could find is an [unofficial AppImage i havent tested yet](https://github.com/pkgforge-dev/PokeMMO-AppImage)~

~[latest commit on the flatpak](https://github.com/flathub/com.pokemmo.PokeMMO/commit/47921177a5c95ad197fa11e2dc8c99740e0f2e9e) explains kinda why the old installer method doesnt work, its a native app now (propably java AOT compilation), my guess is the old package just did the minecraft-launcher way and kicked off a jar download and launch it. means need a complete rework~

~outside of flatpak [you can download the binary from their site](https://pokemmo.com/en/downloads/linux/) tho there is propably a rolling release model - thats obove my expertise in nix packaging.~

~the binary itself wont run on nix out of the box~:

```log
$ ./PokeMMO
Could not start dynamically linked executable: ./PokeMMO
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld

$ file PokeMMO
PokeMMO: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, BuildID[sha1]=688d1b040f1c15341f266faa9f014584e46ce080, for GNU/Linux 3.2.0, stripped
```

---

https://github.com/PokeMMO/pokemmo-launcher

seems like the official launcher, tho was kinda buried in github search. would need to test tho if that works
