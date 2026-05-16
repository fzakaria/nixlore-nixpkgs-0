From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: avoid cpuinfo in build
Date: Sat, 16 May 2026 12:23:58 +0000
Message-ID: <520713.c4466838456@nixpkgs.nixlore.dev>
In-Reply-To: <520713@nixpkgs.nixlore.dev>
References: <520713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520713#issuecomment-4466838456
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, didn't know about that detail making it ZHF, thanks for the extra info!
I'd prefer something along the lines of what we do with tensorflow:
https://github.com/NixOS/nixpkgs/blob/542931791cbebf6a9d93c78c22bfc3cd0bec319d/pkgs/development/python-modules/tensorflow/default.nix#L79-L81
Our stdenv has flags for avx2 support, imo we should
- provide an override interface to force enable/disable avx2 (and others for which we have stdenv flags)
- default to stdenv.hostPlatform defined support
- not rely on cpu feature discovery during build


We have flags for:
```
stdenv.hostPlatform.sse3Support
stdenv.hostPlatform.avx2Support
stdenv.hostPlatform.avxSupport
stdenv.hostPlatform.avx512Support
```

I do not see a flag for `sse2`, seeing upstream i *think* it should be fair to just enable sse2 whenever we enable avx2 and disable it if we don't need it for avx2.
