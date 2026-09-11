From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-06-23, ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-07-06
Date: Fri, 11 Sep 2026 03:26:46 +0000
Message-ID: <539002.c5628994055@nixpkgs.nixlore.dev>
In-Reply-To: <539002@nixpkgs.nixlore.dev>
References: <539002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539002#issuecomment-5628994055
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is all of the wuffs stuff necessary? I don't have a linux machine to test easily at the moment, but I've been working on fixing the macOS build, and
```nix
wuffs-release = let
  src = pkgs.fetchFromGitHub {
  owner = "google";
  repo = "wuffs-mirror-release-c";
  tag = "v0.3.5";
  hash = "sha256-AMuAaCbNJYnSeac1B1IRSUh4rlE2KphT04/Ak4Pig5M=";
  };
in pkgs.runCommand "wuffs-include" {} ''
  mkdir -p $out/include/wuffs
  cp ${src}/release/c/wuffs-v0.3.c $out/include/wuffs/
'';
```
was sufficient to let me dump `wuffs-release` in the `buildInputs`, and (along with some other unrelated fixes) it compiles and runs correctly for me without needing the `postPatch` and `preConfigure` modifications that you've provided here. Not sure if that's insufficient on Linux though.
