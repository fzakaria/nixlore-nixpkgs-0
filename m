From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsshub: 0-unstable-2026-07-05 -> 2026.10.15-8431.b4a7c36
Date: Thu, 15 Oct 2026 13:40:17 +0000
Message-ID: <572172.c6193469944@nixpkgs.nixlore.dev>
In-Reply-To: <572172@nixpkgs.nixlore.dev>
References: <572172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572172#issuecomment-6193469944
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did some digging and I don't think patch 02 is needed anymore. See also #547741 .
> 
> The patch was originally fixing two upstream problems in build-routes.ts: the process hanging after writing route metadata (fixed with exit(0) in 2025-05), and a hard-coded analytics fetch() that broke sandboxed builds (stubbed out in #463265). Both are gone upstream now: the fetch moved to build-docs.ts, which we never run, and since [DIYgod/RSSHub@cb0791cb](https://github.com/DIYgod/RSSHub/commit/cb0791cb) the dev registry is lazy, so importing lib/registry no longer executes every route module.

Thank you! 
Removed legacy patch and bumped to the latest release.

And BTW, do you mind if I add myself as a co-maintainer?
I use NixOS and RSSHub everyday, having 2 maintainers would help keep updates and fixes timely.
