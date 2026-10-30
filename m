From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport release-26.05] python3Packages.fpdf2: disable test failing with Pillow 13.0.0
Date: Fri, 30 Oct 2026 04:28:05 +0000
Message-ID: <580486.c6514980792@nixpkgs.nixlore.dev>
In-Reply-To: <580486@nixpkgs.nixlore.dev>
References: <580486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580486#issuecomment-6514980792
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until this merges, this overlay unblocks local builds. Remove it after.

```nix
nixpkgs.overlays = [
  (final: prev: {
    python3Packages = prev.python3Packages.overrideScope (_: pysuper: {
      fpdf2 = pysuper.fpdf2.overridePythonAttrs (old: {
        disabledTests = old.disabledTests ++ [ "test_image_with_explicit_dimensions" ];
      });
    });
  })
];
```

Verified on release-26.05.
