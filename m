From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: do not start at boot when used as NetworkManager backend
Date: Mon, 09 Nov 2026 10:22:36 +0000
Message-ID: <563952.c6737641231@nixpkgs.nixlore.dev>
In-Reply-To: <563952@nixpkgs.nixlore.dev>
References: <563952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563952#issuecomment-6737641231
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing, @Frontear. I had described the details in #551427 but should have summarized them here.
It’s a timing-dependent race, so it only shows up with some driver/hardware combinations and boot timings. In my logs (see the issue), iwd logs No default interface for wiphy 0 before udev interface=wlan0 arrives, and never recovers.
