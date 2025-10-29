From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tailscale: `tailscaled-autoconnect.service` prevents `multi-user.target` from reaching "active" state when server errors
Date: Wed, 29 Oct 2025 03:25:01 +0000
Message-ID: <430756.c3459472238@nixpkgs.nixlore.dev>
In-Reply-To: <430756@nixpkgs.nixlore.dev>
References: <430756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430756#issuecomment-3459472238
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, changing `systemd.services.tailscaled-autoconnect.serviceConfig.TimeoutStartSec` to `1` in my case has fixed it.

And also, it does clear by itself after 90 seconds by default, but I feel like the default should be much lower and documented better. Originally I got the impression that it would just never boot into multi-user.target without internet, and I can't think of use cases where `tailscaled-autoconnect.service` should block for more than a few seconds. This is problematic especially for laptops where you sometimes boot without internet. Thanks.
