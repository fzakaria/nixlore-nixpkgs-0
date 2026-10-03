From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: fix finalAttrs compatibility
Date: Sat, 03 Oct 2026 23:23:14 +0000
Message-ID: <519440.c5974562566@nixpkgs.nixlore.dev>
In-Reply-To: <519440@nixpkgs.nixlore.dev>
References: <519440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519440#issuecomment-5974562566
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work here, @abathur and @ShamrockLee. :)

@ShamrockLee This interface seems to have a bit of a weird issue:

```nix
nix-direnv.overrideAttrs (prev: {
  version = "3.2.0-unstable-2026-09-26";
  src = prev.passthru.originalSrc.overrideAttrs {
    rev = "b0557d237b0194958d2666c5ee82c20b41d1c9da";
    hash = "sha256-qBJSo5OgjGM7EBpJ2unVwi4B6hNmhjyp+ERstoCSIPI=";
  };
});
```

This overrides the `src` of the *`transformDrv`'d derivation*, and not the inner one, like I naively expected. Is there some escape hatch to override the `src`?

(I'll write some documentation if it's spooky and nonobvious enough, or maybe even if it's not.)
