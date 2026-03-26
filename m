From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] croaring: 4.3.1 -> 4.6.1, adopt
Date: Thu, 26 Mar 2026 12:34:49 +0000
Message-ID: <501403.c4134341963@nixpkgs.nixlore.dev>
In-Reply-To: <501403@nixpkgs.nixlore.dev>
References: <501403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501403#issuecomment-4134341963
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is related to https://github.com/NixOS/nixpkgs/issues/445447
Not sure if it's Nix specific or global

Patching the CMake file allowed `manticoresearch` to build without issue:
```nix
postPatch = ''
  substituteInPlace CMakeLists.txt --replace-fail \
    "cmake_minimum_required(VERSION 2.8...3.15)" \
    "cmake_minimum_required(VERSION 3.15)"
'';
```

But https://github.com/RoaringBitmap/CRoaring is pretty active, so an upstream PR + patch is better (if not Nix only)
