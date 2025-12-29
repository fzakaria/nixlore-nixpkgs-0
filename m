From: "micartey" <micartey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Mon, 29 Dec 2025 14:17:00 +0000
Message-ID: <433058.c3696652753@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3696652753
X-GitHub-Login: micartey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soo... Here is my config:

```nix
{
  services.sunshine = {
    enable = true;
    autoStart = false;
    capSysAdmin = true;
    openFirewall = true;
  };
}
```

When I run it as a user systemd service it crashes with a huge dump core. Right after connecting to it.
The last logs are:

```
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.858]: Info: Using normal encoding mode
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.858]: Info: Using default rate control
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.866]: Info: Minimum FPS target set to ~15fps (66.6667ms)
Dez 29 15:14:07 home sunshine[461082]: [2025-12-29 15:14:07.872]: Error: Couldn't import RGB Image: 00003009
```

When I install sunshine to my system and run it as admin, it doesn't crash, but I have no sound.
Something seems wrong with the `capSysAdmin` option. The sound issue (probably) happens because sunshine needs to run as the same user as my sound service
