From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi-rbw: rofi-rbw miss dependency on Typer python library.
Date: Fri, 08 Aug 2025 03:50:23 +0000
Message-ID: <431670.c3166473763@nixpkgs.nixlore.dev>
In-Reply-To: <431670@nixpkgs.nixlore.dev>
References: <431670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431670#issuecomment-3166473763
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For info, ROFI_RBW_TYPER var doesn't exist in rofi-rbw code.

A working config for wayland is:

```nix
  home.packages = with pkgs; [
    wtype
  ];

programs.rofi = {
    enable = true;
    # Modes to enable. For custom modes see man 5 rofi-script.
    modes = [
      "drun"
      {
        name = "rbw";
        path = lib.getExe pkgs.rofi-rbw;
      }
    ];
    # List of rofi plugins to be installed.
    plugins = with pkgs; [
      rofi-rbw
    ];

  };
```

Either xdotool or wtype should be automatically installed when installing rofi-rbw.
