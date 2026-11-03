From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Tue, 03 Nov 2026 10:49:10 +0000
Message-ID: <581583.c6601671624@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6601671624
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that we don't keep an easily accessible index that list all `meta.broken` packages is in my view a tooling failure: `meta.broken` should be a warning light, not a grave yard.[1]

I definitely agree, and indexing marked broken is very doable. I've done it in my very early poc project. Some interesting links:

Marked broken across nixpkgs: https://nixkeeper.com/?view=broken
Darwin packages marked broken across nixpkgs: https://nixkeeper.com/?view=broken&platform=darwin
Packages that never built in at least one platform they are listed: https://nixkeeper.com/?view=unbuilt
Darwin packages that never built: https://nixkeeper.com/?view=unbuilt&platform=darwin

Other interesting lists:
Upstream gone: https://nixkeeper.com/?view=upstream&refine=upstreamgone
Upstream archived: https://nixkeeper.com/?view=upstream&refine=upstreamarchived
Upstream renamed: https://nixkeeper.com/?view=upstream&refine=upstreamrenamed
Upstream moved (owner changed): https://nixkeeper.com/?view=upstream&refine=upstreammoved

https://maintainermode.org/ by Jonas has many of the same ideas I've come with, plus the review panels and a proper server. I loved it, though I miss some features like the estimated date the update bot will retry a package.

My poc was initially just a personal tracker running via gh pages (it still does, but the community pages are static pages hosted in cloudflare pages) mainly used by myself and the gaming team.
