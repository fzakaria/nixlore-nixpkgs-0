From: "adamzwakk" <adamzwakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tuigreet: Unrecognized option config
Date: Sun, 10 Aug 2025 21:57:45 +0000
Message-ID: <432629.c3172919270@nixpkgs.nixlore.dev>
In-Reply-To: <432629@nixpkgs.nixlore.dev>
References: <432629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432629#issuecomment-3172919270
X-GitHub-Login: adamzwakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have fixed this with not specifying tuigreet as my package, even though I specified greetd.tuigreet before. /shrug

```
services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd hyprland";
        user = "greeter";
      };
    };
  };
```

gets me in now, sorry for the issue!
