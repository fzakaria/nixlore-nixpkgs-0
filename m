From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 18:37:51 +0000
Message-ID: <540530.c5108268699@nixpkgs.nixlore.dev>
In-Reply-To: <540530@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#issuecomment-5108268699
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one thing is the default cursor search path (`~/.icons:/usr/share/icons:/usr/share/pixmaps`) won't work on nixos. The readme in the repo suggests this
```
  settings = {
    cursor = {
      theme = "Bibata-Modern-Ice";
      size = 24;
      path = "${pkgs.bibata-cursors}/share/icons";
    };
    keyboard = {
      layout = "us";
    };
  };
```
which works, but i think it would be better not having to interpolate it into the config option, something like what `programs.regreet.cursorTheme` does:
```
  cursorTheme = {
    name = "Bibata-Modern-Ice";
    package = pkgs.bibata-cursors;
  };

  settings = {
    cursor.size = 24;
    keyboard.layout = "us";
  };
```
which we could do with this and a corresponding `cursorTheme` option declaration
```nix
  programs.noctalia-greeter.settings.cursor = mkIf (cfg.cursorTheme != null) {
    theme = mkDefault cfg.cursorTheme.name;
    path = mkDefault "${cfg.cursorTheme.package}/share/icons";
  };
```
using mkDefault so folks could set the path with the readme method if they wanted. what do people think?
