From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.uv-build: decouple from uv
Date: Fri, 31 Oct 2025 14:02:25 +0000
Message-ID: <457247.c3473227504@nixpkgs.nixlore.dev>
In-Reply-To: <457247@nixpkgs.nixlore.dev>
References: <457247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457247#issuecomment-3473227504
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a little surprised to see this PR causing rebuilds. Is it because `uv` builds all of the workspace, whereas `uv-build` uses `buildAndTestSubdir = "crates/uv-build";`, but had previously inherited its `cargoDeps` value from `uv`?

EDIT: that can't be it, because `uv`'s `cargoHash` value currently matches that of `uv-build`'s `cargoDeps.hash` value.
I guess it stems from environment variable names in `uv-build` changing?
