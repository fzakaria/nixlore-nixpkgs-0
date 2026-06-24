From: "aSapien" <aSapien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ly: v1.1.x fails to launch with error `etc/ly/setup.sh doesn't exist`
Date: Wed, 24 Jun 2026 20:01:12 +0000
Message-ID: <438679.c4793145879@nixpkgs.nixlore.dev>
In-Reply-To: <438679@nixpkgs.nixlore.dev>
References: <438679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438679#issuecomment-4793145879
X-GitHub-Login: aSapien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vonfry @aanderse I finally found the root cause of the issue. `/etc/ly/setup.sh` is set as `setup_cmd` when `/etc/ly/config.ini` contains an invalid value. When the config parser fails `ly` discards the whole config and uses the defaults.

For example this creates an invalid `config.ini` and `setup_cmd` will point to `/etc/ly/setup.sh`:
```
  services.displayManager = {
    ly.enable = true; 
    ly.settings = {
      animation = "non-existing"; # breaks the parser
    };
  };
```

>[!TIP] 
>Using a valid config eliminates non-existing `setup.sh` issue.

---

>[!CAUTION] 
>#### However, a **new** issue arises on *Wayland* when `setup_cmd` resolves to `sessionData.wrapper`:

#### A login results in a blank screen with blinking cursor. 

It seems that `sessionData.wrapper` contains x11 specific initialization, which doesn't apply to wayland:

https://github.com/NixOS/nixpkgs/blob/1ab79b94f1a4facdf7a8b414cb09fb5e3fab4e2d/nixos/modules/services/x11/display-managers/default.nix#L63-L139

So, to fix this issue, should we conditionally set `setup_cmd`?
- if `services.xserver.enable`: set `sessionData.wrapper` - same as today
- otherwise: set `${config.services.displayManager.ly.package}/etc/setup.sh` - confirmed working on wayland

Alternatively, we can maintain status quo, instruct users to manually override the `setup_cmd` on Wayland.

WDYT?
