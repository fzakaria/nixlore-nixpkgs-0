From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Wed, 29 Apr 2026 13:32:17 +0000
Message-ID: <513610.c4344168151@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4344168151
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you put a _raw_ control sequence in a string, it serializes to a double-quoted one in TOML. Getting the raw control sequence in a Nix string is a pain because Nix's escaping is incomplete (or undocumented, which is effectively the same), but you can get them via JSON. For example, this is my test snippet for Alacritty bindings:

```nix
      alacritty.settings.keyboard.bindings = let
        ctrl-b = builtins.fromJSON ''"\u0002"'';
      in [
        {
          key = "Minus";
          mods = "Super";
          chars = "${ctrl-b}1";
        }
      ];
```

In `.config/alacritty/config.toml` it looks like this:

```toml
[[keyboard.bindings]]
chars = "\u00021"
key = 'Minus'
mods = 'Super'
```

I'd say it's better behaviour than passing an escape sequence _un_escaped into the resulting TOML (the value is literally what I passed).
