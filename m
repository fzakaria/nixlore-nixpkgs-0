From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.12.4 -> 3.13.1
Date: Tue, 26 May 2026 12:37:35 +0000
Message-ID: <518799.c4544083851@nixpkgs.nixlore.dev>
In-Reply-To: <518799@nixpkgs.nixlore.dev>
References: <518799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518799#issuecomment-4544083851
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add
```
"-DCMAKE_CROSSCOMPILING_EMULATOR=${stdenv.hostPlatform.emulator buildPackages}"
```
to cmakeFlags, this fixes the riscv cross-build for me

tested with
```
nix build -L .#pkgsCross.riscv64.gdal
```
