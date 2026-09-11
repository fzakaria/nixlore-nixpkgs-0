From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: inherit license in wrapper
Date: Fri, 11 Sep 2026 12:26:57 +0000
Message-ID: <562151.c5634420808@nixpkgs.nixlore.dev>
In-Reply-To: <562151@nixpkgs.nixlore.dev>
References: <562151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562151#issuecomment-5634420808
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why inherit anything at all? The license is covered accurately in the dependencies and the wrapper itself is almost meaningless to assign a license, because the creative work is Nixpkgs MIT, but if there's creative work done by the caller, it's partially its license, which is basically not knowable.
Not 100% sure about `AND`, IANAL, but you could use something `licenses.AND ([ /* Nixpkgs */ licenses.mit ] ++ map (p: p.meta.license) ...)`.
