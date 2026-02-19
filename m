From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Thu, 19 Feb 2026 04:33:34 +0000
Message-ID: <476425.c3924636896@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3924636896
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chatgpt said the firmware was dodgy, in particular the MediaTek T700 firmware doesn't support suspend/resume, and the Windows drivers was hacked to work around this. Not sure if this true or not.

I never had problems connecting which is kind of amazing. Supposedly my provider supports IPv6, and I am only getting IPv4. Probably got a config wrong somewhere. 

After upgrading to latest nixos 24.11 suddenly it seems that my previous work arounds do not work anymore.

For reference:

1. My first work around was always to disconnect the modem connection before suspend. If trying to suspend without disconnecting modem, then reconnect (as suspend attempt would disconnect), disconnect, and try again. Yes, that seems nonsense. But it worked for a while.

2. Second work around:

```nix
  systemd.services.disable-wwan-suspend = {
    description = "Disable WWAN before sleep";
    wantedBy = [
      "sleep.target"
      "suspend.target"
      "hybrid-sleep.target"
    ];
    before = [
      "sleep.target"
      "suspend.target"
      "hybrid-sleep.target"
    ];
    script = ''
      ${pkgs.networkmanager}/bin/nmcli radio wwan off
    '';
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = false;
      User = "root";
    };
  };

  # Optional: Create a complementary service to re-enable on resume
  systemd.services.enable-wwan-resume = {
    description = "Re-enable WWAN after resume";
    wantedBy = [ "post-resume.target" ];
    after = [ "post-resume.target" ];
    script = ''
      ${pkgs.networkmanager}/bin/nmcli radio wwan on
    '';
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = false;
      User = "root";
    };
  };
```

This worked until I updated to latest nixos 25.11 (from early 25.11), then it stopped working.

3. 3rd work around: use hibernate instead of suspend, so far this has been flawless, not tried it a lot. And of course hibernate is slower then suspend.

4. 4th work around, will replace my hack with what @manuel-plavsic suggested above.
