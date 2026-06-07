From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qui: serve config from the Nix store
Date: Sun, 07 Jun 2026 23:01:28 +0000
Message-ID: <525437.c4644359650@nixpkgs.nixlore.dev>
In-Reply-To: <525437@nixpkgs.nixlore.dev>
References: <525437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525437#issuecomment-4644359650
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shoot, I didn't realize that was for backwards compat. Definitely a ding on this PR's direction. My thinking was to create a minimal diff to achieve the goals you correctly clarified above. But it sounds like maybe we both prefer a different direction anyway.

To answer your questions:

1. No, based on my reading of [this section of the upstream source](https://github.com/autobrr/qui/blob/10063388f8403ee9cae34a29e8f1e92d0d90582e/internal/config/persist.go#L25-L74), the symlink direction would not end up with a 400 error. qui would succeed (200) and overwrite the symlink with the imperative changes. Then, on the next system activation, systemd would silently overwrite with a symlink again, undoing whatever was changed.
2. Yes, the env var approach would have no migration issues as far as I can tell; it would be an in-place upgrade. The only caveat I see is the `externalProgramAllowList` option isn't available through env vars.

So, in my opinion, the env var approach is the most principled: it allows mixing imperative/declarative config, and an attempted UI mutation of a nix-managed field returns a clear policy message instead of an opaque filesystem error or silent shenanigans. But it is marginally more complicated to maintain, and there is a small gap in coverage.

If you agree, I'm happy to close this PR and open a new one with that implementation. If not, I still think the current PR is a mild improvement.
