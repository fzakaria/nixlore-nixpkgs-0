From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Mon, 23 Feb 2026 22:51:23 +0000
Message-ID: <493446.c3947784015@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3947784015
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you can try using something like:

```
systemd.services.modemmanager-stop-before-suspend = {
  description = "Stop ModemManager before suspend";
  wantedBy = [ "sleep.target" ];
  before = [ "sleep.target" ];
  serviceConfig = {
    Type = "oneshot";
  };
  script = ''
    systemctl stop ModemManager.service
  '';
};

systemd.services.modemmanager-start-after-resume = {
  description = "Start ModemManager after resume";
  wantedBy = [ "suspend.target" ];
  after = [ "suspend.target" ];
  serviceConfig = {
    Type = "oneshot";
  };
  script = ''
    systemctl start ModemManager.service
  '';
};
```

I asked ChatGPT to convert the two commands to oneshot services. You might have to adapt them if they don't work like this. I'll also try to use the oneshot systemd services alternative in my config tomorrow, as here it is already late.
