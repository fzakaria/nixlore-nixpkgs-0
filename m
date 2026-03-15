From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: Wake on WLAN requires manual enabling after every boot
Date: Sun, 15 Mar 2026 19:19:06 +0000
Message-ID: <500173.c4063713762@nixpkgs.nixlore.dev>
In-Reply-To: <500173@nixpkgs.nixlore.dev>
References: <500173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500173#issuecomment-4063713762
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is that every time I reboot WoWLAN breaks, because the settings aren't applied. I then have to manually re-apply them.

In that case, it may have to do with the initrd. At least for udev rules, if the interface comes up and is configured in stage 1, the normal udev rules (`services.udev.extraRules`) won't be applied in stage 2.

I guess the same thing might be happening for .link files (which are still handled by udev).
