From: "SamuelMartineau-INKAS" <SamuelMartineau-INKAS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xvfb: _FontTransOpen: Unable to Parse address
Date: Mon, 23 Feb 2026 14:34:22 +0000
Message-ID: <480978.c3945123041@nixpkgs.nixlore.dev>
In-Reply-To: <480978@nixpkgs.nixlore.dev>
References: <480978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480978#issuecomment-3945123041
X-GitHub-Login: SamuelMartineau-INKAS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be due to the `Xvfb` derivation not having [`font-util`](https://search.nixos.org/packages?channel=unstable&show=font-util) in its `buildInputs`.

This can be fixed ad-hoc with something along the lines of:
```
xvfb.overrideAttrs (old: {
      buildInputs = old.buildInputs ++ [ font-util ];
})
```

I am not sure why this is not included. It might have been an accidental omission, or it might have been purposeful to ["try to reduce its reverse closure"](https://github.com/NixOS/nixpkgs/blob/1523f1c98731cf1e5be897869d9d0c0e5361a30e/pkgs/by-name/xv/xvfb/package.nix#L2).

It should also be noted that the [`xorg-server`](https://search.nixos.org/packages?channel=unstable&show=xorg-server) package provides a version of `Xvfb` with `font-util` bundled.
