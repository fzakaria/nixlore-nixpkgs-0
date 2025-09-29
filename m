From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: `withAddons` causes spurious config update warnings
Date: Mon, 29 Sep 2025 16:16:27 +0000
Message-ID: <447179.c3347906737@nixpkgs.nixlore.dev>
In-Reply-To: <447179@nixpkgs.nixlore.dev>
References: <447179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447179#issuecomment-3347906737
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that seems to be the issue. Strangely, I'm using the theme file packaged straight from the Nix package itself. So it's odd that the version doesn't match.

I tried removing the version:

```nix
builtins.removeAttrs 
  (lib.importJSON "${pkgs.ankiAddons.recolor}/share/anki/addons/recolor/themes/(dark) Catppuccin Mocha.json") 
  [ "version" ]
```

But that didn't stop the warnings. What worked for me is setting the version attribute explicitly:

```nix
let
  inherit (pkgs.ankiAddons) recolor;
  version = builtins.splitVersion recolor.version;
in
(lib.importJSON "${recolor}/share/anki/addons/recolor/themes/(dark) Catppuccin Mocha.json")
// {
  version = {
    major = lib.toInt (builtins.elemAt version 0);
    minor = lib.toInt (builtins.elemAt version 1);
  };
};
```

A bit of a mouthful though.

Btw, I opened a PR that allows you to pass a JSON file directly:

- https://github.com/NixOS/nixpkgs/pull/447208

This will allow you to avoid the entirely unnecessary `lib.importJSON` IFD above.
