From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: drop obsolete Dolphin FHS dependencies
Date: Thu, 26 Nov 2026 11:26:53 +0000
Message-ID: <592469.rc4707707156@nixpkgs.nixlore.dev>
In-Reply-To: <592469.patch.f8e7c78f7c8d@nixpkgs.nixlore.dev>
References: <592469@nixpkgs.nixlore.dev> <592469.patch.f8e7c78f7c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592469#discussion_r4707707156
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
> @@ -96,24 +96,6 @@ buildFHSEnv {
> [...]
> -      mbedtls
> -      lzo
> -      sfml
> -      gsm
> -      wavpack
> -      orc
> -      nettle
> -      gmp

RPCS3 and PCSX2 still need gmp (their AppImages don't bundle it): `error while loading shared libraries: libgmp.so.10: cannot open shared object file`. We could move it to the RPCS3 group with a comment that PCSX2 needs it too. 

Snes9x also links `libportaudio.so.2`, so portaudio could go under Snes9x. Actually, snes9x seems to be currently broken. I got it to work with those:
```
      # Snes9x
      libepoxy
      minizip
      gtkmm3
      glibmm_2_4
      cairomm_1_0
      libsigcxx_2_0
      gdk-pixbuf
      portaudio
```

Those are the ones I noticed, I wasn't able to test all runners.
