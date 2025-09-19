From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] hm: improve architecture detection ("unrecognized command-line option '-msse4.1'")
Date: Fri, 19 Sep 2025 09:31:26 +0000
Message-ID: <444018.c3311448594@nixpkgs.nixlore.dev>
In-Reply-To: <444018@nixpkgs.nixlore.dev>
References: <444018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444018#issuecomment-3311448594
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this overlay applies your patch without pointing at an unmaintained patch:

```nix
  # 2025-09-19 https://github.com/NixOS/nixpkgs/pull/444018
  hm = prev.hm.overrideAttrs (prev': {
    patches =
      prev'.patches
      ++ [
        (final.fetchpatch2 {
          name = "really-fix-building-on-arm.patch";
          url = "https://github.com/johnrichardrinehart/hm/commit/f3947be0720bfd9ce3312478d64cd35a619c5eae.patch";
          hash = "sha256-etKCfcTlX9bGEwBKqawC0CEoB8Y2FGE6Sr8Ae0ihvuM=";
        })
      ];
  });
```
