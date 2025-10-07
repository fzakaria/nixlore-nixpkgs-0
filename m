From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Swift
Date: Tue, 07 Oct 2025 13:07:24 +0000
Message-ID: <449453.c3376816808@nixpkgs.nixlore.dev>
In-Reply-To: <449453@nixpkgs.nixlore.dev>
References: <449453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449453#issuecomment-3376816808
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For any deadbeef users, I have everything building again with this flake input, based on the last successful swift build on hydra:

```nix
nixpkgsOldSwift.url = "github:NixOS/nixpkgs/acb2dd9285c7064825907bf3e581a60e3bdaf133";
```

and this overlay:

```nix
(final: prev: {
  deadbeef = prev.deadbeef.override (deadbeefOld: {
    swift-corelibs-libdispatch =
      inputs.nixpkgsOldSwift.legacyPackages."${pkgs.system}".swift-corelibs-libdispatch;
  });
})
```

This may or may not be the most sensible way to achieve such a workaround.
