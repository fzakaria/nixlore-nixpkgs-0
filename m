From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Tue, 31 Mar 2026 16:30:50 +0000
Message-ID: <498572.c4163907084@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4163907084
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that browser updates are expected to be tested and merged quickly, so the maintenance effort shouldn't be underestimated. If this package tends to fall behind, it may be removed from nixpkgs again.

One thing differentiating helium from other less-popular browsers like Zen is that it is represented by a set of patches instead of being a direct chromium fork. This means that it's not tied to a specific release of chromium as long as the patches don't fail to apply, so the updates are automated. Even more, in case the patches do fail to apply, the result would be hydra failing to build helium as compared to it building a version of it that is based on an older version of chromium. This means that the package in nixpkgs is always up to date with the upstream chromium version.

The question is, if the package breaks sometimes, is it much better than it being vulnerable, as people would just not update their nixpkgs as long as the package doesn't build, so idk
