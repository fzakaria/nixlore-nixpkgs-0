From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Sat, 28 Feb 2026 22:19:51 +0000
Message-ID: <493446.c3978146891@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3978146891
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ii. does not work. You can get rid of those udev lines.

I think I found a workaround that works. First of all, keep the two services defined here https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3953349677 in your config. Whenever you want to suspend, manually enter `nmcli radio wwan off` in the terminal (and maybe wait 2-3 second afterwards for the 5g modem to enter correctly a low-power state)., and then suspend.

Manually it works fine for me.

I tried creating this service to automate stuff, but it does not work (`Mar 01 02:06:51 the-world NetworkManager[2352]: <warn>  [1772327211.1128] modem-broadband[wwan0mbim0]: failed to disconnect modem: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: Object does not exist at path “/org/freedesktop/ModemManager1/Modem/0”` - the modem is "not to be found" after the suspend button was clicked, and this is logged immediately before the service below even gets to be called).
```
    # Disable WWAN radio via nmcli before ModemManager is stopped on sleep,
    # so the radio is cleanly shut down before the modem daemon itself exits.
    systemd.services.NetworkManager-radio-wwan-off-before-sleep = {
      description = "Disable WWAN radio before sleep";
      wantedBy = [ "sleep.target" ];
      before = [ "ModemManager-stop-before-sleep.service" ];
      after = [ "NetworkManager.service" ];
      requires = [ "NetworkManager.service" ];

      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${pkgs.networkmanager}/bin/nmcli radio wwan off";
      };
    };
```
I will be busy the next days. I'll get this new service working correctly once I have time again, unless you have some time to play with it first ;)
