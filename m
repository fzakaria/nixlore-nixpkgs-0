From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-verity-store: expose data corruption on xhci
Date: Sat, 04 Jul 2026 20:55:11 +0000
Message-ID: <469968.c4883779344@nixpkgs.nixlore.dev>
In-Reply-To: <469968@nixpkgs.nixlore.dev>
References: <469968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469968#issuecomment-4883779344
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t believe it was fixed upstream. I have a workaround. I don’t intend to merge this in nixpkgs.

I’ve tried to debug this in the kernel, this looks like a buffer getting overwritten in the xhci requests handler. This only triggers when running through the prefetcher thread of verity. I’ve kind of reached my limit to how far I could debug this in the kernel. There is an [upstream bug](https://bugzilla.kernel.org/show_bug.cgi?id=220861) opened, nobody picked it up as far as I can tell.
