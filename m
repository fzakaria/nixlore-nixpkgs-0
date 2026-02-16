From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Mon, 16 Feb 2026 18:25:32 +0000
Message-ID: <476425.c3909936538@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3909936538
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am using Niri. Adding a systemd service to shutdown wwan before/after suspend sometimes helps, but not always. Sometimes the computer refuses to go to sleep in the first place. Othertimes the computer will go to sleep but keep waking up. Worse case scenario - which fortunately isn't happening right now - the computer will wake up but lose all access to the storage device and as such won't be able to go to sleep again (and can't do anything until force resetting).
> 
> The kernel logs have messages that the mtk_t7xx module - used for the Fibocom 350-GL card - is what is preventing sleep, and unloading that module will get sleep to work properly (but then of course I lose the modem and have to reboot to get that back).
> 
> chatgpt says that the FM350‑GL card - which is based on the MediaTek T700 chipset is dodgy. It suggested replacing the card, but then admitted that the bios in my computer locks down the cards I can use (Thinkpad Carbon X1 Gen 11). I did see a hack that claims to unlock the bios (not tested).
> 
> I have also seen the theory that hibernate might work better then suspend; not tested extensively yet.

I have the same card (FM350-GL). Now suspend/resume works great for me, although I don't know what exactly happened (maybe some driver was updated upstream, or KDE Plasma leverages some optimization - around 5 days ago I updated the system and I also enabled KDE Plasma).

Up until 5 days ago, I always experienced the same exact issues you mentioned (unless I run `run0 systemctl stop ModemManager` before suspending the system, which in my case prevented the system from automatically waking up again after some seconds).

I honestly think it is some KDE Plasma optimization that stops `ModemManager` before suspend.
