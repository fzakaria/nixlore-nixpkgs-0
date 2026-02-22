From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems: Internally translate -gnuabielfv<1,2> to -gnu + gcc.abi
Date: Sun, 22 Feb 2026 18:33:32 +0000
Message-ID: <493090.c3941497386@nixpkgs.nixlore.dev>
In-Reply-To: <493090@nixpkgs.nixlore.dev>
References: <493090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493090#issuecomment-3941497386
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
let
  pkgs = import ./. { };
  triplets = [
    "powerpc64-linux"
    "powerpc64-unknown-linux-gnuabielfv1"
    "powerpc64-unknown-linux-gnuabielfv2"
    "powerpc64-unknown-linux-musl"
  ];
  examples = [
    "ppc64-elfv1"
    "ppc64-elfv2"
  ];
  inheritDetails = platform: {
    inherit (platform) config isAbiElfv1 isAbiElfv2;
    parsed-abi = builtins.removeAttrs platform.parsed.abi [ "assertions" ];
    gcc-abi = platform.gcc.abi or null;
  };
in
(builtins.map (triplet:
  let
    crossPkgs = import ./. { crossSystem = triplet; };
  in
  (inheritDetails crossPkgs.stdenv.hostPlatform) // {
    via = "triplet-${triplet}";
  }
) triplets)
++ (builtins.map (example:
  let
    crossPkgs = pkgs.pkgsCross.${example};
  in
  (inheritDetails crossPkgs.stdenv.hostPlatform) // {
    via = "example-${example}";
  }
) examples)
```

```nix
[
  {
    config = "powerpc64-unknown-linux-gnu";
    gcc-abi = "elfv1";
    isAbiElfv1 = true;
    isAbiElfv2 = false;
    parsed-abi = {
      _type = "abi";
      abi = "elfv1";
      name = "gnu";
    };
    via = "triplet-powerpc64-linux";
  }
  {
    config = "powerpc64-unknown-linux-gnu";
    gcc-abi = "elfv1";
    isAbiElfv1 = true;
    isAbiElfv2 = false;
    parsed-abi = {
      _type = "abi";
      abi = "elfv1";
      name = "gnu";
    };
    via = "triplet-powerpc64-unknown-linux-gnuabielfv1";
  }
  {
    config = "powerpc64-unknown-linux-gnu";
    gcc-abi = "elfv2";
    isAbiElfv1 = false;
    isAbiElfv2 = true;
    parsed-abi = {
      _type = "abi";
      abi = "elfv2";
      name = "gnu";
    };
    via = "triplet-powerpc64-unknown-linux-gnuabielfv2";
  }
  {
    config = "powerpc64-unknown-linux-musl";
    gcc-abi = "elfv2";
    isAbiElfv1 = false;
    isAbiElfv2 = true;
    parsed-abi = {
      _type = "abi";
      name = "musl";
    };
    via = "triplet-powerpc64-unknown-linux-musl";
  }
  {
    config = "powerpc64-unknown-linux-gnu";
    gcc-abi = "elfv1";
    isAbiElfv1 = true;
    isAbiElfv2 = false;
    parsed-abi = {
      _type = "abi";
      abi = "elfv1";
      name = "gnu";
    };
    via = "example-ppc64-elfv1";
  }
  {
    config = "powerpc64-unknown-linux-gnu";
    gcc-abi = "elfv2";
    isAbiElfv1 = false;
    isAbiElfv2 = true;
    parsed-abi = {
      _type = "abi";
      abi = "elfv2";
      name = "gnu";
    };
    via = "example-ppc64-elfv2";
  }
]
```
