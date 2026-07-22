From: "auscaster" <auscaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcey: init at 3.6.5
Date: Wed, 22 Jul 2026 12:43:23 +0000
Message-ID: <504862.rc3630271480@nixpkgs.nixlore.dev>
In-Reply-To: <504862.rc3628212021@nixpkgs.nixlore.dev>
References: <504862@nixpkgs.nixlore.dev> <504862.rc3628212021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504862#discussion_r3630271480
X-GitHub-Login: auscaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcey/package.nix b/pkgs/by-name/so/sourcey/package.nix

Good catch, thank you. That mismatch was drift from a tag-naming change on our side (releases are now `v`-prefixed, e.g. `v3.6.5`), so the bare `3.3.10` tag the old hash was pinned to no longer matched.

I've bumped the package to the current release `3.6.5` and pinned the tag explicitly as `v${finalAttrs.version}`. Both hashes are now regenerated and verified against a real build on current master:

- `src`: `sha256-l1MpeJKGlQfiLCtCNMlG6ZEDYYLTMIy+N9sddDkxKXc=`
- `npmDepsHash`: `sha256-Wwa7//iSvBmLCogVqk8aAUX9kn9FZsndvX00JBoXI+0=`

I also added `passthru.updateScript = nix-update-script { }` so this tracks upstream automatically from here on.
