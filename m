From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Tue, 24 Feb 2026 16:43:45 +0000
Message-ID: <493446.c3953378082@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3953378082
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comment is beside the point here. It is a general issue with modems. Due to tracking, I personally don't want to be connected to a tower all the time or having to remember to disconnect when I am home. I came up with this code in case one wants to always start the computer without a cellular connection.

```
    # Ensure that the modem does not connect to the tower
    # on boot. This way the device's location is not
    # automatically tracked by the ISP.
    # Since this oneshot service is run before ModemManager
    # starts, the modem is not connected to the tower not a
    # even for short time.
    systemd.services.NetworkManager-radio-wwan-initial-setup = {
      description = "Disable WWAN radio on first ModemManager start";
      wantedBy = [ "multi-user.target" ];
      before = [ "ModemManager.service" ];
      after = [ "NetworkManager.service" ]; # Wait for NetworkManager
      requires = [ "NetworkManager.service" ]; # Ensure NetworkManager is running

      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true; # Marks as "done" so it won't run again on successive ModemManager activations (i.e., after the machine resumes from suspend).
        ExecStart = "${pkgs.networkmanager}/bin/nmcli radio wwan off";
      };
    };
```

If you suspend your laptop, the radio wwan setting will be remembered (might make sense, e.g., when switching trains).
However, if you restart the machine, you will have to manually connect to cellular data (imagine you are home for multiple days, it makes no sense to be connected to the 5G if there is WLAN at home).

Can you test if this also works for you? I will include this in the wiki in the next few days, together with the suspend/resume issue, if we find a working solution.
