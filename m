From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Sun, 04 Oct 2026 20:46:05 +0000
Message-ID: <559244.c5984219293@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5984219293
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out both the sysupdate and udev things were harmless. The udev daemon makes the socket itself regardless, and the sysupdate thing didn't matter because the automatic update service was *already broken*. Easy enough to fix both things though so that's done.

I'm not sure what to do about the NvPCR stuff. @nikstur indicated that we need https://github.com/systemd/systemd/pull/43948 for those, and that it's fine for them to be broken. I'm not sure why it's fine for those to be broken, but I'm also not familiar with the measured boot implementation in lanzaboote, so for now I'll just approve this and it can be merged or blocked by someone who knows more.
