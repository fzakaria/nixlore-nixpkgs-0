From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen: 6.19.5 introduces severe AMD IOMMU boot regression
Date: Thu, 12 Mar 2026 16:57:46 +0000
Message-ID: <496329.c4048398074@nixpkgs.nixlore.dev>
In-Reply-To: <496329@nixpkgs.nixlore.dev>
References: <496329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496329#issuecomment-4048398074
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the post-release hotfixes originate on the lore.kernel.org mailing lists or the upstream stable git tree before they make it into a formal point release.
If you want to see if/how NixOS is applying them to the vanilla kernel before an official release, you'll want to check the nixpkgs repo—specifically the pkgs/os-specific/linux/kernel/ directory. When there's a show-stopping bug (like the recent IOMMU regression), maintainers will often use a fetchpatch inside the kernelPatches attribute of the vanilla kernel's derivation to pull the raw commit directly from git.kernel.org.
Vanilla gets these band-aids quickly, but since Zen is a massive out-of-tree patchset, those same vanilla hotfixes usually aren't applied to Zen to avoid nasty merge conflicts, leaving Zen broken until the upstream Zen maintainers push a fix.
