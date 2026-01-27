From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Tue, 27 Jan 2026 09:20:08 +0000
Message-ID: <427528.c3804050662@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3804050662
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicating my message from Matrix:

I think that this needs to be **reverted**. I believe it hasn't made it into a stable release yet. The breakage it causes for non-trivial use-cases is extensive and hard to recover from. This kind of massive change to a core component of the system (wifi!) should be feature-flagged, and not just rolled out like that without a way to turn it off.

If this makes it into a stable release as-is it is very likely that some people with enterprise networking setups (even something as simple as eduroam) end up offline after upgrading, until they roll back. For more complicated setups (such as TPM-based authentication) I haven't even been able to get this to work yet, as it requires complicated configuration of a plethora of additional accesses (to devices, mutable files, dynamic libraries and so on).

Of course the general idea is laudable, but something this core needs to be done more carefully.
