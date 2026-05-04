From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blueman: remove duplicate `ExecStart`
Date: Mon, 04 May 2026 07:38:43 +0000
Message-ID: <516323.c4369104189@nixpkgs.nixlore.dev>
In-Reply-To: <516323@nixpkgs.nixlore.dev>
References: <516323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516323#issuecomment-4369104189
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right so in my approach I was trying to combine `mkIf cf.withApplet` with `systemd.user.services.blueman-applet.enable = cfg.withApplet;` and 

```nix
systemd.user.services.blueman-applet = lib.mkIf cfg.withApplet {
  serviceConfig = lib.mkIf cfg.withApplet {
    ExecStart = "${pkgs.blueman}/bin/blueman-applet";
    # OR
    ExecStart = [ 
      "" # Clears the existing ExecStart if I'm not wrong
      "${pkgs.blueman}/bin/blueman-applet" # Define our own
    ];
  };
};
```

But it was still a WIP. It would be nice if you could implement this, in case the user wants to enable/disable the applet. It's also fine with me if you want to completely remove the option :)
