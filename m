From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: set system.autoUpgrade.dates default value to 04:44
Date: Wed, 08 Oct 2025 14:56:15 +0000
Message-ID: <449587.c3381964737@nixpkgs.nixlore.dev>
In-Reply-To: <449587@nixpkgs.nixlore.dev>
References: <449587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449587#issuecomment-3381964737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not really familiar with `nix` and the nix-daemon, but it sounds like Nix should not GC artifacts that running processes need. Although, this might be impossible to determine prior to full evaluation, and therefore at all, due to Nix evaluation being lazy.

It doesn't but auto-upgrade allows rebooting and gc can take longer than 30 minutes, so this might get interrupted mid way in a reboot.

https://search.nixos.org/options?channel=unstable&show=system.autoUpgrade.allowReboot&query=autoupgrade*reboot

> If this discussion continues revolving around whether we should use 04:37, 04:40, or 04:44, then this discussion is pointless and further proves that we should just remove the default value.

If we agree on removing that, then lets do that.

> Of course this elegance is brittle and assumes hidden functionality and complexity, but at least the code is brief.

If you rely on the exact time, than it is probably a good idea to define the value regardless if it is the default or not.

> As previously stated, this trivially collides with every schedule that is a multiple of 1, 2, or 5 minutes (1 * 2^3 * 5 = 40).

For a cron job that runs that often, is it really a problem if one is missed? Also a reboot on server hardware might take 5 or even 10 minutes, so multiple could be missed.
