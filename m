From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: disable nova_core and drm_nova
Date: Tue, 03 Feb 2026 12:35:48 +0000
Message-ID: <486458.c3841059725@nixpkgs.nixlore.dev>
In-Reply-To: <486458@nixpkgs.nixlore.dev>
References: <486458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486458#issuecomment-3841059725
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's autoloaded when matching PCI device is present. If nouveau is enabled, due to alphabetic order it's loaded before nova (drm/nouveau < nova_core/nova_core) so everything is fine. However if you disable nouveau then nova gets actually loaded which is not supposed to happen.

This was what causes #473350, where the fix of the time is to add it to the module blacklist when Nvidia driver is enabled. However people might also just blacklist nouveau without using nvidia driver (e.g. VFIO). While they can auto add nova_core to the blacklist themselves too, I think it's better to not ship nova_core to users at this stage.
