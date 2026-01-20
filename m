From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu6, icamerasrc: update packages, fix platform-specific hal
Date: Tue, 20 Jan 2026 17:34:27 +0000
Message-ID: <481796.c3774123436@nixpkgs.nixlore.dev>
In-Reply-To: <481796@nixpkgs.nixlore.dev>
References: <481796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481796#issuecomment-3774123436
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wireplumber snippet made all the difference

Good to know, thanks for testing! Should we add this to the `hardware.ipu6` module as well then?

> switching over to pipewire

I made the same observation. The pipewire image quality was quite blurry/grainy and had a green-blue tint for me as well. I chose to force V4L2 as other applications which do not yet implement pipewire/libcamera (zoom, discord, etc) don't play nice with the resource conflict.

> still seeing tens of ipu6 cameras and one Dummy video device (0x000000)

Me too, I wonder what is causing this loop.

Also, on a completely different issue, the ipu6-drivers seem to break hibernation, or at least no longer work after resume.
