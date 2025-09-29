From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki: `withAddons` causes spurious config update warnings
Date: Mon, 29 Sep 2025 13:33:17 +0000
Message-ID: <447179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447179
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`anki.withAddons` will warn you when a plugin tried to update its config, which is useful for debugging:

https://github.com/NixOS/nixpkgs/blob/3ba94658f039035d17ff6b963e6fb4c66093ccf0/pkgs/games/anki/with-addons.nix#L75-L78

But some plugins, like [recolor](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/anki/addons/recolor/default.nix#L20) will *always* try to update its config on startup for some reason. This will trigger spurious and unnecessary warnings.

A good solution here is to allow the user to silence warnings for specific modules, something like:

```nix
anki.override {
  ignoreModuleUpdate = [
    "recolor"
  ];
}
```

I believe this override should work without requiring a full rebuild.

@junestepp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447179
