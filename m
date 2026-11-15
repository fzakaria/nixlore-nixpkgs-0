From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Sun, 15 Nov 2026 03:57:36 +0000
Message-ID: <537108.c6888856120@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#issuecomment-6888856120
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We want to use system libraries as often as possible.
> 
> Why? Just curious

there are a couple reasons, but the single most prominent one is that it allows us to centralize handling of updates. if every package vendored its own copy of a critical package like zlib, when a security update to zlib is released (like happened just last week!), we now have to track down every version of zlib in every package and update it (hint: this won't happen. we don't have the manpower or the tooling for that). in rust packages, that means either convincing upstreams to cut a release or patch lockfiles ourselves. it's much, *much* easier for us update zlib in one (1) place, and have that immediately benefit every other package in nixpkgs. you also get some smaller benefits, like avoiding building a copy of zlib in every separate package or gaining e.g. performance improvements when upstreams cut a new release.

it also sort of ties into the same reason nixpkgs is "one thing", as opposed to separate distributions for each individual package. we generally aim to provide a cohesive package set where everything uses our versions of packages, and we tie them together so that we can handle them all centrally. the usage of every package vendoring its own lockfiles and pinned rust dependencies is actually a compromise here for the sake of practicality; if we were to use the typical system dependency model, we'd ship every rust crate as part of nixpkgs and update them separately. that's not really viable right now, but for system libraries, nixpkgs is *really* good at shipping those (given, you know, it's our entire job), and so it makes sense to do it for those.
