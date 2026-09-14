From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: allow /nixos-closure to always exist
Date: Mon, 14 Sep 2026 19:05:53 +0000
Message-ID: <552833.c5669210007@nixpkgs.nixlore.dev>
In-Reply-To: <552833@nixpkgs.nixlore.dev>
References: <552833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552833#issuecomment-5669210007
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is harmless, but it doesn't make sense.

> In some environments, I've encountered issues where systemd schedules initrd-nixos-activation before initrd-find-nixos-closure

This should not happen. They are not in the same transaction; `initrd-nixos-activation.service` is not scheduled *at all* while `initrd-find-nixos-closure.service` is scheduled. It's not until `initrd-cleanup.service` that it even becomes scheduled, let alone ordered, and `initrd-cleanup.service` is ordered after `initrd.target`. Any circumstance where you were finding `initrd-nixos-activation.service` ordered before `initrd-find-nixos-closure.service` is probably broken for other reasons and not fundamentally fixed by this changed.
