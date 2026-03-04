From: "jungnoh" <jungnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrdp: Expose xorgxrdp build options
Date: Wed, 04 Mar 2026 00:25:45 +0000
Message-ID: <496403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496403
X-GitHub-Login: jungnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to enable glamor for xorgxrdp by adding some dependencies and setting [--enable-glamor to build options](https://github.com/neutrinolabs/xorgxrdp/blob/49746f360ed161b3970002ea789cfa1f95baf6b1/configure.ac#L130).
However [xorgxrdp's derivation](https://github.com/NixOS/nixpkgs/blob/cd14ccce9796eb072263ec557d7809a9c996d0b2/pkgs/by-name/xr/xrdp/package.nix#L34) isn't exposed to nixpkgs, so I had to write an overlay that adds these.

```nix
(final: prev: {
  xrdp = prev.xrdp.overrideAttrs (
    old:
    let
      xorgxrdp = prev.xrdp.xorgxrdp.overrideAttrs (xorgOld: {
        buildInputs = xorgOld.buildInputs ++ [
          final.mesa
          final.libgbm
          final.libepoxy
        ];
        configureFlags = (xorgOld.configureFlags or [ ]) ++ [ "--enable-glamor" ];
      });
    in
    {
      postInstall = builtins.replaceStrings [ "${prev.xrdp.xorgxrdp}" ] [ "${xorgxrdp}" ] old.postInstall;
      passthru = old.passthru // {
        inherit xorgxrdp;
      };
    }
  );
})
```

It would be better if we could configure build options for xorgxrdp without adding an overlay. I see two possible ways to improve this:
 
1. Move xorgxrdp into a separate package so that options can be overridden with `overrideAttrs`.
2. Without moving xorgxrdp into a separate package, add options to xrdp that can be passed into xorgxrdp's derivation.

I'm willing to open a PR but would like input from maintainers on which option to take.
Option 1 seems like the trivial way to fix this, but making xorgxrdp into a separate package might not be a good idea since xorgxrdp without xrdp is pretty useless.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496403
