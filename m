From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Fri, 16 Jan 2026 08:20:18 +0000
Message-ID: <443520.c3758722228@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-3758722228
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will ask Radxa for a hardware with SDIO AIC8800 soon for test and fix it.
> 
> 
> 
> > rwnx_load_firmware :firmware path = /lib/firmware/aic8800D80/fw_patch_table_8800d80_u02.bin

I was able to get this PR running on the Radxa Zero 3W. But I had to create a symlink to /lib/firmware and patch the nix file to not compress the bin files using zstd. Basically making sure the file in question is found in the correct path. AIC loader does not seem to like compressed files.
