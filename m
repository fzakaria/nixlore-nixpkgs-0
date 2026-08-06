From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.88.1 -> 2.88.3
Date: Thu, 06 Aug 2026 08:23:38 +0000
Message-ID: <543299.c5202218362@nixpkgs.nixlore.dev>
In-Reply-To: <543299@nixpkgs.nixlore.dev>
References: <543299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543299#issuecomment-5202218362
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, hold on, maybe I misunderstood the comment. If I'm reading the upstream commits correctly, the "problematic" change is in GCC (17), not in glib, and only because glib lied to the compiler about the side effects of `*_get_type` before the flagged glib change (and some reverse dependencies probably still do).

So we should see breakages on a GCC bump, not on this glib bump IIUC.
