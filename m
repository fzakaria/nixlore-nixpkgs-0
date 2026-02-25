From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Wed, 25 Feb 2026 21:22:12 +0000
Message-ID: <493446.c3962164281@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3962164281
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying it out. Well, at least it is better now. Next time it happens share the logs again, and this time include also roughly 300 lines before and after the event `PM: suspend entry (s2idle)`, so we can see exactly if any specific errors happen before the suspend state is reached.

> Computer still can randomly wake up and then go back to sleep for no apparent reason.

This suggests that `systemd.services.ModemManager-stop-before-sleep` might not be fully reliable.

Once you get and share the logs with the current setup, maybe you can also try replacing `systemd.services.ModemManager-stop-before-sleep` with the following config (you might even not need `systemd.services.ModemManager-restart-after-resume` anymore, but I am not fully sure):

```nix
# Stop ModemManager before sleep.target is reached
systemd.services.ModemManager = {
  conflicts = [ "sleep.target" ];
  before = [ "sleep.target" ];
};
```

This approach pretty guarantees that `ModemManager` cannot coexist with `sleep.target`. I am not a Systemd expert, but there is a chance this might work better. Please, let me know how it plays out. If it is indeed better, I will update the ModemManager article I wrote today: https://wiki.nixos.org/wiki/ModemManager.
