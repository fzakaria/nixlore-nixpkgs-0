From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: BTRFS, failures writing large files, "read only filesytem" or "no space left on device
Date: Thu, 17 Sep 2026 13:33:09 +0000
Message-ID: <558898.c5715211007@nixpkgs.nixlore.dev>
In-Reply-To: <558898@nixpkgs.nixlore.dev>
References: <558898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558898#issuecomment-5715211007
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just able to reproduce the same issue on another laptop, other SSD, stock kernel and without LUKS

> might be possible that 450 vs 500GB there was storage missing!

 This must be some kind of BTRFS issue

on kernel `6.18.52 #1-NixOS SMP PREEMPT_DYNAMIC` again

1. created a BTRFS partition on a 500GB SSD I just got, different brand (WD_BLACK SN850 500GB), 514 power cycles, 8TB read write
2. I moved all the video files from the unencrypted 500GB exFAT partition I used earlier, and there was about 50-100GB space left!
3. BTRFS should use transparent compression to fit MORE files
4. I got "0b of storage left on device" again
