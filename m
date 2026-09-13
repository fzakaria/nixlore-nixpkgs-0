From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskbloom: init at 0.1.0
Date: Sun, 13 Sep 2026 17:27:24 +0000
Message-ID: <550667.c5654870123@nixpkgs.nixlore.dev>
In-Reply-To: <550667@nixpkgs.nixlore.dev>
References: <550667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550667#issuecomment-5654870123
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the `TestScanAggregates` test is failing on [Hydra](https://hydra.nixos.org/build/345085483).

```
structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/xixl6rijr1ii4wm83pbdd7q8rs490va1-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
Building subPackage ./internal/render
Building subPackage ./internal/scan
Building subPackage ./internal/theme
Building subPackage ./internal/treemap
Building subPackage ./internal/ui
Running phase: checkPhase
--- FAIL: TestScanAggregates (0.00s)
    walk_test.go:35: disk 1536 should be >= logical 3500 (block rounding)
FAIL
FAIL	github.com/Zingzy/diskbloom/internal/scan	0.004s
FAIL
```

It builds correctly on my machine, so it seems like a Hydra CI peculiarity might be breaking that specific test (likely due to filesystem/block size differences).
