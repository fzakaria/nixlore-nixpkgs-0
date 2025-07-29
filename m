From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: segfault when opening file
Date: Tue, 29 Jul 2025 08:06:18 +0000
Message-ID: <429237.c3131178380@nixpkgs.nixlore.dev>
In-Reply-To: <429237@nixpkgs.nixlore.dev>
References: <429237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429237#issuecomment-3131178380
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You want an overlay, something like this:
```nix
nixpkgs.overlays = [
  (final: prev: {
    coin3d = prev.coin3d.overrideAttrs {
      src = fetchFromGitHub {
        owner = "coin3d";
        repo = "coin";
        rev = "v4.0.3";
        hash = "sha256-dUFmcUOdNc3ZFtr+Hnh3Q3OY/JA/WxmiRJiU2RFSSus=";
      };
    };
  })
];
```

You can additionally override the `version` field, but that alone wouldn't suffice as it'd cause a hash mismatch on the fetcher. Overriding the `src` will work, but report the wrong version number if you don't also override the `version` (which is usually completely fine).
