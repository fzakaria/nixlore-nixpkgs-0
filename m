From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: navidrome
Date: Thu, 12 Feb 2026 10:48:52 +0000
Message-ID: <481611.c3890134071@nixpkgs.nixlore.dev>
In-Reply-To: <481611@nixpkgs.nixlore.dev>
References: <481611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481611#issuecomment-3890134071
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To quickly get version 0.59.0 up and running, I [added](https://github.com/cimm/nixpkgs/commit/71aa374ad541b41e6fccd543c67b6952d2ccafca) the `CGO_CFLAGS_ALLOW` fix by creating a simple overlay in my `configuration.nix`:

```nix
nixpkgs.overlays = [
  (self: super: {
    navidrome = self.callPackage (pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/cimm/nixpkgs/71aa374ad541b41e6fccd543c67b6952d2ccafca/pkgs/by-name/na/navidrome/package.nix";
      sha256 = "16mfj85w8d7vzc9pgcgjn7a71z7jywqpdn8igk9zp0hw9dvm9rmq";
    }) {};
  })
];
```

This is a temporary solution until a real fix is available. Version 0.60.0 from [unstable](https://search.nixos.org/packages?channel=unstable&query=navidrome) builds for me, but it [doesn't index](https://github.com/navidrome/navidrome/issues/5006) my music library, so it's not a viable option for now.
