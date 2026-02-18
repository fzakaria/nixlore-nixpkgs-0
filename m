From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Wed, 18 Feb 2026 22:04:47 +0000
Message-ID: <476425.c3923455546@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3923455546
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I take back what I said in my previous comments. Even under KDE Plasma, suspend/resume has been showing the same dodgy behaviour again today. Thus, suspend/resume still sometimes works and sometimes not.

I have now added this to my config:
```
powerManagement.powerDownCommands = "systemctl stop ModemManager";
powerManagement.powerUpCommands = "systemctl start ModemManager";
```

So far this seems to prevent the system from immediately resuming after entering sleep mode _for me_. However, I'll keep in mind that this kind of solution did not fully work for you @brianmay. Btw, you specifically said "Adding a systemd service to shutdown wwan before/after suspend sometimes helps, but not always". Did you just shutdown the connection, or the entire modem manager service? If you only targeted the connection, I am pretty sure my two lines above should fix it for you.

@hustlerone I hope that you will be find a way to get your modem working reliably soon.
