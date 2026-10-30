From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.fpdf2 2.8.9
Date: Fri, 30 Oct 2026 04:29:07 +0000
Message-ID: <580380.c6514993295@nixpkgs.nixlore.dev>
In-Reply-To: <580380@nixpkgs.nixlore.dev>
References: <580380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580380#issuecomment-6514993295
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

Verified on release-26.05. See https://github.com/NixOS/nixpkgs/pull/580486#issuecomment-6514980792
