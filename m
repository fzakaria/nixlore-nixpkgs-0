From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: disable nova_core and drm_nova
Date: Tue, 03 Feb 2026 13:33:03 +0000
Message-ID: <486458.c3841354242@nixpkgs.nixlore.dev>
In-Reply-To: <486458@nixpkgs.nixlore.dev>
References: <486458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486458#issuecomment-3841354242
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, they should use `vfio_pci.ids`. But the point is that under no circumstance should the driver (in its current state) be actually used by end user. It is a driver in development, it is not stable (UAPI or otherwise), and we put `default n`  there and a disclaimer in the Kconfig help text for a reason. (This is a request from the Nova GPU driver team)

I view the enablement of Nova to be accidental due to how config is generated.
