From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Tue, 24 Feb 2026 16:38:39 +0000
Message-ID: <493446.c3953349677@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3953349677
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`powerDownCommands` and `powerUpCommands` are getting depricated in 26.11, so it makes to find a better alternative.

I update my config. The new highlights:
- With `oneshot` (guaranteeing **blocking** functionality - also means the service is not a daemon) and `before = [ "sleep.target" ];`, `ModemManager` is guaranteed to be stopped before suspend when using the `ModemManager-stop-before-sleep` service below.
- Resuming should also be fine with the `ModemManager-restart-after-resume` service below running at `post-resume.target` and `"after = [ systemd-suspend.service ... ]"`. Here, `oneshot` is not used for guaranteeing the ExecStart call is blocking; instead, it ensures the service is not a daemon (i.e., this way the service exits immediately after completion, which is the right thing to do in this case).

It works wonderfully for me. Hopefully, this fixes it for you. Let me know ;)

```
    # Stop ModemManager before sleep.target is reached
    # due to a bug with the WWAN module, which otherwise
    # wakes up the system immediately after suspend
    # (not all WWAN modules present this bug).
    systemd.services.ModemManager-stop-before-sleep = {
      wantedBy = [ "sleep.target" ];
      before = [ "sleep.target" ];

      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${pkgs.systemd}/bin/systemctl stop ModemManager.service";
      };
    };

    # Enable ModemManager shortly after resume from suspend.
    # This way the modem can be easily enabled within
    # the desktop environment's networks' applet.
    # This is necessary due to the custom
    # ModemManager-stop-before-sleep service above.
    systemd.services.ModemManager-restart-after-resume = {
      description = "Restart ModemManager after resume";
      wantedBy = [ "post-resume.target" ];
      after = [
        "systemd-suspend.service"
        "systemd-hibernate.service"
        "systemd-hybrid-sleep.service"
      ];

      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${pkgs.systemd}/bin/systemctl restart ModemManager.service";
      };
    };
```

BTW, this approach is much better than the `powerDownCommands`/`powerUpCommands` one, as the `ModemManager` is no longer unnecessarily managed also on boot, shutdown and when rebuilding NixOS.
