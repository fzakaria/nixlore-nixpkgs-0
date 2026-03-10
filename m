From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: only create systemd units when used
Date: Tue, 10 Mar 2026 17:57:38 +0000
Message-ID: <498320.c4033378932@nixpkgs.nixlore.dev>
In-Reply-To: <498320@nixpkgs.nixlore.dev>
References: <498320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498320#issuecomment-4033378932
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer to find some way to remove unused units, but it seems like this might be more trouble than it's worth.

I do agree.
Removing the units outright when there are no commands does look more sophisticated, on the other hand it requires very particular dependency handling.
Basically the later units have to depend on the earlier units at all times, and the additional units for the power management commands need to hook themselves in between those (using *Before=*, *After=*, and *WantedBy=*) to ensure they become a step within the boot process while leaving the original dependency intact.
It makes it very easy for someone six months down the line to accidentally drop the dependency of the later units to the earlier ones thinking "the post boot command unit already takes care of that" just for the unit ordering to go out the window on machines without any commands.

To be clear, I think having the more sophisticated solution is better, I just also think we need some very clear documentation on NixOS-specific unit dependencies if we want to make this work in the long run.

All that said, my Hydra was happy with the last version of this PR (though I didn't check the general dependency chain for consistency), and I'll hop over and do the same for the newly opened PR.
Again thanks for your work on this!
