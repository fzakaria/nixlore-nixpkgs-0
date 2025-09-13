From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dedup bcachefs filesystems before unlocking
Date: Sat, 13 Sep 2025 20:08:33 +0000
Message-ID: <429126.c3288791318@nixpkgs.nixlore.dev>
In-Reply-To: <429126@nixpkgs.nixlore.dev>
References: <429126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429126#issuecomment-3288791318
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're defining the mount-points in Nix, why would you not be using an identical `device` value for each when you can just put it in a let-binding? The `autoScrub` module already dedupes by `device` field, so that should be completely fine.

If deduping by UUID is really what you want, but the information is only available at runtime, then you could make a service that detects bcachefs filesystems at runtime and then starts a single parameterised unit passing the UUID in. Then again, this still might be overcomplicating things, since it seems kind of silly to have multiple bcachefs filesystems in the first place given it's subvolumes and multi-device capabilities.
