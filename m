From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 23 Oct 2026 09:18:05 +0000
Message-ID: <573955.c6361633968@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6361633968
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a distribution, we have to think differently than an individual developer.

From a developer's perspective, it is perfectly fine to let Factor write to XDG_CACHE_HOME on occasion. As a distribution, we have to observe build hygiene. We can neither trust data we have not verifiably built ourselves, nor can we put data at users' places, because we cannot imply what users have to do with it. So, we are stuck with our own paths.

Building and caching all staging images is the best thing to do, because it only has to be done once and can be cached across systems. So, effectively, nobody will ever have to do that locally. They will just download the ready-made build product from the nix cache.
