From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolvconf: Enable by default
Date: Sun, 26 Apr 2026 10:40:30 +0000
Message-ID: <512584.c4321838541@nixpkgs.nixlore.dev>
In-Reply-To: <512584@nixpkgs.nixlore.dev>
References: <512584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512584#issuecomment-4321838541
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So now every service that takes over /etc/resolv.conf needs to explicitly disable resolvconf, right? I'm on mobile currently, but did you look for any other existing such services in-tree?

I can't find any myself. There's tons of programs which rely on resolvconf and/or /etc/resolv.conf but do not write to it. For example, NetworkManager explicitly handles `networking.resolvconf.enable`.

> I'm also wondering if we can somehow avoid breakage for out of tree services.

Unless we fixed the circular dependency another way, I don't think so. I would argue the simpler behaviour introduced here is easier to debug if it does end up breaking somewhere.
