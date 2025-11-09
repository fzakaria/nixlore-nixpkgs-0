From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sun, 09 Nov 2025 20:34:58 +0000
Message-ID: <449939.c3508812628@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3508812628
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sanderhollaar In this issue, the boot-process dies before even the first systemd message is visible somewhere. And "dies" means no more interaction with machine possible. My wireless-usb-keyboard loses its connection to the machine, showing as disconnected, like if the usb dongle wasn't plugged in. Waiting doesn't change anything in this situation for me, for others some watchdog steps in and resets the system - this probably depends on the bios. So, this is more of a "doesn't boot at all"-topic instead of a "it's just very slow". 

@Eveeifyeve Some responses in here (for example @matthiasdotsh) already confirmed the same issue without lanzaboote. But we might have two different issues showing the same symptoms, where one involves lanzaboote and the other doesn't. 

Some members also confirmed kernel 6.18rc is working where 6.17.x didn't. I'd like to use that for a test, if someone volunteers.

To my knowledge, there's currently no build configuration for the upcoming kernel version in nixos. To get a newer kernel requires providing a url and hash to nix (at least that's what I'd guess). Compared to that, 6.17.x and all the other supported versions have customized configurations in nix, sometimes with special flags applied. I wonder: Can someone build a custom kernel version providing the url and hash of a 6.17.x source - building the same way the 6.18rc was built - and test that version? 

If that kernel boots, it basically must be an issue with the way nixos builds the kernel.
