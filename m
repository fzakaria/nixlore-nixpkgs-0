From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tiled: r-ryantm merge caused package downgrade, 1.11.90 is actually older than 1.11.2
Date: Sun, 17 Aug 2025 10:01:02 +0000
Message-ID: <433541.c3194279483@nixpkgs.nixlore.dev>
In-Reply-To: <433541@nixpkgs.nixlore.dev>
References: <433541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433541#issuecomment-3194279483
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Normally, nix-update should handle the pre-release flag properly. To verify, I checked out the commit from PR [#403048](https://github.com/NixOS/nixpkgs/pull/403048) and ran nix-update, which indeed upgraded from 1.11.90 to 1.11.2.

No, nix-update should not handle the pre-release flag correctly by default. Not sure why this happened. It could be that nix-update actually updates by the creation date of the tag, not its version number. This could be different from nixpkgs-update, which is used by default.

In any case, `nix-update` does have a new `--use-github-releases` flag: https://github.com/Mic92/nix-update/pull/403

This respects the pre-release information correctly - I suggest you set the `passthru.updateScript` to nix-update + this flag.
