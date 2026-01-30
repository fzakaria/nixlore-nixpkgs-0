From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Fri, 30 Jan 2026 12:56:13 +0000
Message-ID: <427528.c3823621546@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3823621546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't initialize supplicant interface: GDBus.Error:fi.w1.wpa_supplicant1.UnknownError: wpa_supplicant couldn't grab this interface.

From what google shows me, that could be a red herring and was already an issue before.

https://forum.manjaro.org/t/troubles-with-networkmanager/38420/5
https://askubuntu.com/questions/1542014/wifi-doesnt-find-networks-after-sleep-mode-ubuntu-24-04-msi-laptop
https://github.com/NixOS/nixpkgs/issues/222181

This should be fixed with the sleep fix already done. If you're current issue is different, please share that.

> The toggle needs to completely undo the original changes.

What you are asking for, is running a service that talks to potentially untrusted input with complete root permissions, so every exploit would be fatal. I understand that migrating of that can be painful but we need to start somewhere and try to move in the right direction and for that we need feedback. I think having an option which opens things up for the next release(s) is great but we then also need to receive actionable feedback where we can improve things and make the secure default work properly.

> but I don't think that mandating proper ownerships of some files is that unreasonable. Still, I could throw in a CAP_DAC_OVERRIDE and it would also revert that, if you insist.

No, it isn't. I think the best example is ssh: when there permissions are to wide, it just refuses to use the files.
