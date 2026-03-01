From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Sun, 01 Mar 2026 12:57:32 +0000
Message-ID: <493446.c3979913549@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3979913549
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add this too

```nix
    security.polkit.extraConfig = ''
      polkit.addRule(function(action, subject) {
        if (action.id == "org.freedesktop.login1.suspend" ||
            action.id == "org.freedesktop.login1.suspend-multiple-sessions" ||
            action.id == "org.freedesktop.login1.hibernate" ||
            action.id == "org.freedesktop.login1.hibernate-multiple-sessions") {
            return polkit.Result.NO;
        }
      });
    '';
```

to hide the default suspend and hibernate options in your DE.

I don't know exactly why, but after adding the polkit config, the D-Bus Suspend Call (step 4) needs root privileges now.
I prepended `run0` to the command in my config, so it looks now like this:

```sh
run0 ${pkgs.dbus}/bin/dbus-send --system --print-reply \
          --dest=org.freedesktop.login1 \
          /org/freedesktop/login1 \
          org.freedesktop.login1.Manager.Suspend boolean:true
```

And I also added:

```nix
  security = {
    run0 = {
      wheelNeedsPassword = false;
    };
  };
```

(maybe it works also with `sudo` requiring password, but I did not test that)
