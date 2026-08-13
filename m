From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: add RestartSec
Date: Thu, 13 Aug 2026 10:27:25 +0000
Message-ID: <534020.c5279123378@nixpkgs.nixlore.dev>
In-Reply-To: <534020@nixpkgs.nixlore.dev>
References: <534020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534020#issuecomment-5279123378
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The logs showed it crashed too often too quickly, and then systemd stopped trying to restart it due to rate-limiting.
> 
> Either way, with a RestartSec=10, it did come up.

@flokli This is not the correct fix: You're just changing the race condition a bit.

If you want a service to reliably restart without any systemd rate-limiting, you need `StartLimitIntervalSec = 0`; that is the systemd option that stops systemd from giving up:

```
    # zigbee2mqtt terminates when the USB Zigbee adapter is unplugged;
    # ensure it always restarts.
    systemd.services.zigbee2mqtt = {
      serviceConfig = {
        Restart = "always";
        RestartSec = 5;
      };
      unitConfig.StartLimitIntervalSec = 0; # ensure `Restart = "always"` is always honoured
    };
```

(I noticed that because I had `RestartSec = 5;` in my config, and the backport of this broke the eval of my `system.autoUpgrade` with an `conflicting definition` error. I think if we backport such things we need to declare them so that they don't break such evals; though that is of course not always easy to predict.)
