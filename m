From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd bootloop bug which could brick some devices
Date: Sat, 01 Nov 2025 13:49:29 +0000
Message-ID: <455398.c3476389773@nixpkgs.nixlore.dev>
In-Reply-To: <455398@nixpkgs.nixlore.dev>
References: <455398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455398#issuecomment-3476389773
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, in cases where you need to ping package maintainers, it is okay to ping all listed maintainers. 

In this case, though, sadly, I think the fix is to wait for upstream (SystemD) to release a new version that contains the fix made in https://github.com/systemd/systemd/pull/39089. which looks like it got backported to v258.1. Unfortunately, SystemD is fairly complex and a core part of having a working system, so it may take some time for it to make it our way. @flokli @arianvp @ElvishJerricco @aanderse @LordGrimmauld can any of you give further insight on when this might happen? I tried searching in Hydra but couldn't find anything myself.

As for switching to Grub either long/short term, Grub can take more to setup if you have complex setup where SystemD-boot is more automatic in detecting your setup. Compare the amount of options in https://mynixos.com/nixpkgs/options/boot.loader.systemd-boot vs https://mynixos.com/nixpkgs/options/boot.loader.grub.
