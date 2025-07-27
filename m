From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: allow use with other WM/DE
Date: Sun, 27 Jul 2025 15:25:43 +0000
Message-ID: <428803.c3124491850@nixpkgs.nixlore.dev>
In-Reply-To: <428803@nixpkgs.nixlore.dev>
References: <428803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428803#issuecomment-3124491850
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guttermonk the correct configurations (as of now) are as following:

```
  # normal login config:
  services.displayManager.autoLogin.enable = false;
  services.displayManager.cosmic-greeter.loginSessionCommand = "${lib.getExe config.programs.hyprland}";

  # automatic login config:
  services.displayManager.autoLogin.enable = true;
  services.displayManager.cosmic-greeter.autologinSessionCommand = "${lib.getExe config.programs.hyprland}";
```

Also, can you please share the output of `tail -n +1 $(systemctl cat display-manager.service | grep -o ' /nix/store.*-greetd.toml')`?
