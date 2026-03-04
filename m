From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Wed, 04 Mar 2026 22:35:45 +0000
Message-ID: <493446.c4000732521@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-4000732521
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nmcli radio wwan off
> systemctl suspend
> ```
works if you wait a few seconds in between. If you run the second command without waiting for the modem to go in low-power mode it is not guaranteed that it will work. On the other hand, the script of mine waits exactly until the modem is in confirmed low-power mode and then lets the computer enter suspend mode.

> was hoping for a solution where I can close the laptop lid

I understand what you mean; it is kind of annoying like this. It is, however, always better to have a cumbersome yet working suspend than no suspend at all. Maybe there is still a way where calling suspend works normally: https://systemd.io/INHIBITOR_LOCKS/ can potentially help us. I already tried using them without success. However, I must also say I was very busy when I did, and still am until March 20. I will probably give it another go again after this date.

You should not need `ModemManager-stop-before-sleep` and `ModemManager-restart-after-resume` anymore.

Really, just try my solution. When you want to suspend just search for this "app" and press enter, like in the screenshot:

https://github.com/user-attachments/assets/870cbee5-00fc-4d50-8aac-8a8981ffd584

_Note: I renamed the desktop app from Correct Suspend (what is present my snippet) to Disable WWAN and Suspend, as it makes more sense for me._
