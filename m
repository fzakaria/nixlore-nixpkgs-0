From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Sun, 01 Mar 2026 22:45:27 +0000
Message-ID: <493446.c3981206291@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3981206291
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I had moved the command that stops `ModemManager` in `correctSuspendScript`. However, you have made me realize that I forgot to include it there.

So, `ModemManager-stop-before-sleep` seems to be totally unnecessary. Therefore, it also does not make sense to restarte `ModemManager` on resume anymore. So, I am going to remove `ModemManager-restart-after-resume` too.

I'll also quickly list the two reasons why the script has this structure:

- In `correctSuspendScript`, I first disable the `wwan` connection because if I keep the connection on and I run `mmcli -m any --set-power-state-low`, for some reason the modem exists the low state immediately and reconnects to the `wwan` connection.

- If you run `nmcli radio wwan off` before `mmcli -m any --set-power-state-low` it will still work, but there is an error in the logs (I don't remember exactly, but something isn't set fully correctly).

I hope that Niri allows taking advantage of `terminal = true` defined in the .desktop file. The terminal should open and show you the steps (since everything that is logged is also `echo`ed).
