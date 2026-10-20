From: "camini" <camini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Tue, 20 Oct 2026 06:20:39 +0000
Message-ID: <575192.c6284770635@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6284770635
X-GitHub-Login: camini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another affected package: xpad-noone

Same failure as in this issue, hit on a full system build with xpad-noone in boot.extraModulePackages (together with xpadneo, xone, v4l2loopback).

nixpkgs 09063bd1f2b36fd9fd793c36dfade7bd40a93dfc (2026-10-17), kernel linux_6_18 (6.18.57)
nixos-rebuild build fails in linux-6.18.57-modules.drv:
xpad-noone’s installPhase copies the .ko by hand (install *.ko) instead of using modules_install, so no .ko.cer is generated.
