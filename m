From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: fix cargoDeps inherited attribute overriding
Date: Thu, 18 Dec 2025 10:37:28 +0000
Message-ID: <435239.c3669619505@nixpkgs.nixlore.dev>
In-Reply-To: <435239@nixpkgs.nixlore.dev>
References: <435239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435239#issuecomment-3669619505
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee What is the state of this PR? Why is it a draft?

This PR looks reasonable to me.

I think it is pretty close to fixing #415397. On the basis of this PR, just changing `args.cargoHash` to `finalAttrs.cargoHash` is enough:
```nix
let
  pkgs = import <nixpkgs> { config = { }; overlays = [ ]; };
in
{
  kanataBumped = pkgs.kanata.overrideAttrs (old: {
    version = assert old.version != "1.10.1"; "1.10.1";
    src = old.src.overrideAttrs {
      hash = "sha256-jzTK/ZK9UrXTP/Ow662ENBv3cim6klA8+DQv4DLVSNU=";
    };
    cargoHash = "sha256-qYFt/oHokR+EznugEaE/ZEn26IFVLXePgoYGxoPRi+g=";
  });
}
```
