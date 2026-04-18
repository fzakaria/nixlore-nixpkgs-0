From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libiconvReal: make default on Darwin
Date: Sat, 18 Apr 2026 17:15:24 +0000
Message-ID: <511070.c4274198747@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070#issuecomment-4274198747
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know what Homebrew does for this?

https://github.com/Homebrew/homebrew-core/issues/195325#issuecomment-2431570600 suggests they default to Apple’s libiconv (from the SDK not self-compiled) because it doesn’t cause too many issues in practice. I don’t know whether that has changed, but given that Homebrew tries to link against system libraries when possible, I doubt it.

MacPorts also appears to default to the system libiconv, which is surprising given that they are more likely to prefer linking against libraries they’ve packaged.

> I’m worried about the divergence from the standard macOS build environment – we could instead, say, patch Autoconf, which would make autoreconfHook do the right thing.

Apple’s implementation has shifted from GNU libiconv to a fork of FreeBSD’s libiconv with (incomplete and buggy) modifications for compatibility with GNU libiconv. Applications that really care about libiconv don’t seem to like it due to the incomplete compatibility changes. Maybe Apple will fix it, but it doesn’t seem like it.

We’re already linking our own implementation regardless. It could be Apple’s fork or GNU libiconv. It would be less maintenance work for us to switch back to GNU libiconv over continuing to use the fork.
