From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Fri, 12 Sep 2025 08:24:53 +0000
Message-ID: <442017.c3284274600@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#issuecomment-3284274600
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can test `bcc` but save rebuilds by building the following expression at the Nixpkgs project root at the tip of this feature branch:

```nix
let
  pkgsBase = (
    builtins.getFlake
      "git+file:${toString ./.}?ref=origin/nixos-unstable"
  ).legacyPackages.${builtins.currentSystem};
  pkgsChanged = import ./. { };
in
pkgsBase.callPackage pkgsChanged.bcc.override {
  inherit (pkgsChanged) cmake;
}
```

It builds on my x86_64-linux NixOS machine (with `--impure --expr`). The specified `cmakeEntries` is included in the printed cmake flags.
