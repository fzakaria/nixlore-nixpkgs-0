From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/pinned: update
Date: Tue, 05 Aug 2025 12:13:26 +0000
Message-ID: <431124.r3088020976@nixpkgs.nixlore.dev>
In-Reply-To: <431124@nixpkgs.nixlore.dev>
References: <431124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431124#pullrequestreview-3088020976
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This reminds me: it may be nice to use a flake to managed the CI pins.

That way we could use `nix flake lock` and `nix flake update` tooling to update, it'd also allow using nix3 CLIs if we expose the CI attributes as flake outputs in a `ci/flake.nix`, although an empty flake would also work.

The actual `ci/default.nix` could read `ci/flake.lock` directly using `builtins.fromJSON`, so no need for a hard dependency on flakes if that isn't desired.

Anyway, back on topic: this diff LGTM.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
