From: "yushisora" <yushisora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Mon, 18 May 2026 17:29:08 +0000
Message-ID: <493708.c4480180326@nixpkgs.nixlore.dev>
In-Reply-To: <493708@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#issuecomment-4480180326
X-GitHub-Login: yushisora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for bringing up this merged PR but I am wondering why use the `.desktop` file instead of using the systemd service and socket files installed from the `foot` package?

I am not an experienced nix user but I use the following settings and it works quite well. Is there any downside when comparing with using `.desktop` file?

```nix
    systemd.packages = [pkgs.foot];
    systemd.user.services.foot-server = {
      # explicitly state `wantedBy` so that the service would be included in `/etc/systemd/user/graphical-session.target.wants`
      # and be started by `graphical-session.target`
      wantedBy = ["graphical-session.target"];
      # disable provided default path to prevent messing with `PATH`
      enableDefaultPath = false;
    };
```
