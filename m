From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xpadneo: fails to build xpadneo drv
Date: Thu, 04 Dec 2025 10:15:40 +0000
Message-ID: <467164.c3611315109@nixpkgs.nixlore.dev>
In-Reply-To: <467164@nixpkgs.nixlore.dev>
References: <467164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467164#issuecomment-3611315109
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the overlay as workaround, until fixed:
```nix
_:
_final: prev: {
  linuxPackages_6_18 = prev.linuxPackages_6_18.extend(_lfinal: lprev: {
    xpadneo = lprev.xpadneo.overrideAttrs(old: {
      patches = (old.patches or []) ++ [
        (prev.fetchpatch {
          url = "https://github.com/orderedstereographic/xpadneo/commit/233e1768fff838b70b9e942c4a5eee60e57c54d4.patch";
          hash = "sha256-HL+SdL9kv3gBOdtsSyh49fwYgMCTyNkrFrT+Ig0ns7E=";
          stripLen = 2;
        })
      ];
    });
  });
}
```

The developer sad, that he will release version 0.10 in a view days (https://github.com/atar-axis/xpadneo/issues/562#issuecomment-3596481540).

The patch is from this open PR: https://github.com/atar-axis/xpadneo/pull/566
